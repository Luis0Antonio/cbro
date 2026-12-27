#!/usr/bin/env bash
# Checks cbro's own rules: the size limits, the skill headers and the installer.
# Run it before every commit. CI runs it too.
set -uo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")" || exit 1

core_limit=6000
skill_limit=8000
description_limit=400

failed=0
ok() { echo "ok    $*"; }
bad() {
  echo "FAIL  $*"
  failed=1
}
bytes() { wc -c <"$1" | tr -d ' '; }
gone() { ! [ -e "$1" ] && ! [ -L "$1" ]; } # a link to a deleted folder is not gone
header() { awk 'NR == 1 && $0 == "---" { on = 1; next } on && $0 == "---" { exit } on' "$1"; }
has_every_skill() {
  local dir
  for dir in skills/*/; do
    [ -f "$1/$(basename "$dir")/SKILL.md" ] || return 1
  done
}
has_no_link() { [ -z "$(find "$@" -type l 2>/dev/null)" ]; }

# Sizes. The core file is read in every session, so it has the tightest limit.
n="$(bytes core.md)"
if [ "$n" -le "$core_limit" ]; then
  ok "core.md is $n of $core_limit bytes"
else
  bad "core.md is $n bytes, over the limit of $core_limit"
fi

for dir in skills/*/; do
  name="$(basename "$dir")"
  file="skills/$name/SKILL.md"
  if ! [ -f "$file" ]; then
    bad "skills/$name has no SKILL.md"
    continue
  fi

  n="$(bytes "$file")"
  if [ "$n" -le "$skill_limit" ]; then
    ok "$file is $n of $skill_limit bytes"
  else
    bad "$file is $n bytes, over the limit of $skill_limit"
  fi

  if [ "$(header "$file" | sed -n 's/^name: *//p')" = "$name" ]; then
    ok "$file is named $name"
  else
    bad "$file needs a header with 'name: $name'"
  fi

  # Every description is listed in every session, so it has a limit too.
  description="$(header "$file" | sed -n 's/^description: *//p')"
  n="${#description}"
  if [ "$n" -gt 0 ] && [ "$n" -le "$description_limit" ]; then
    ok "$file has a description of $n of $description_limit characters"
  else
    bad "$file needs a one-line description of 1 to $description_limit characters, it has $n"
  fi

  while IFS= read -r reference; do
    if [ -e "$dir$reference" ]; then
      ok "$file links to $reference, and it exists"
    else
      bad "$file links to missing $reference"
    fi
  done < <(grep -oE '\]\(references/[^)#]+' "$file" | cut -c3-)
done

while read -r name; do
  if [ -f "skills/$name/SKILL.md" ]; then
    ok "the rules name the skill $name, and skills/$name exists"
  else
    bad "the rules name the skill $name, and skills/$name does not exist"
  fi
done < <(grep -ohiE 'the [^a-z ][^ ]*[^a-z ] skill' core.md skills/*/SKILL.md | awk '{ print substr($2, 2, length($2) - 2) }' | sort -u)

for file in core.md skills/*/SKILL.md; do
  # shellcheck disable=SC2016
  while read -r number name; do
    target="$file"
    if [ -n "$name" ]; then
      target="skills/$name/SKILL.md"
    fi
    if grep -q "^## $number\. " "$target" 2>/dev/null; then
      ok "$file points to step $number of $target, and that step exists"
    else
      bad "$file points to step $number of $target, and that step does not exist"
    fi
  done < <(grep -oE 'step [0-9]+( of `[^`]+`)?' "$file" | sed -E 's/^step ([0-9]+)( of `(.*)`)?$/\1 \3/' | sort -u)
done

# The installer, in a throwaway home folder.
home="$(mktemp -d)"
trap 'rm -rf "$home"' EXIT
mkdir -p "$home/.agents" "$home/.claude" "$home/.codex" "$home/.pi/agent/skills"
# Two more Claude Code account folders, one with a space in its name, and a
# folder that only has a similar name.
mkdir -p "$home/.claude-second" "$home/.claude-data backup" "$home/.claude-data"
: >"$home/.claude-second/.claude.json"
: >"$home/.claude-data backup/.claude.json"
printf '# Mine\n\nKeep this line.\n' >"$home/.agents/AGENTS.md"
cp "$home/.agents/AGENTS.md" "$home/original"
ln -s "$home/.agents/AGENTS.md" "$home/.claude/CLAUDE.md"

if HOME="$home" ./install.sh >/dev/null && HOME="$home" ./install.sh check >/dev/null; then
  ok "install, then check passes"
else
  bad "install, then check"
fi

if grep -q '^Keep this line\.$' "$home/.agents/AGENTS.md" &&
  grep -q '^# cbro$' "$home/.agents/AGENTS.md"; then
  ok "install keeps the user's text and adds the core rules"
else
  bad "install must keep the user's text and add the core rules"
fi

if has_every_skill "$home/.claude/skills" && has_every_skill "$home/.codex/skills" &&
  [ "$home/.claude/CLAUDE.md" -ef "$home/.agents/AGENTS.md" ] &&
  [ "$home/.codex/AGENTS.md" -ef "$home/.agents/AGENTS.md" ]; then
  ok "Claude Code and Codex both reach every skill and the core rules"
else
  bad "Claude Code and Codex must both reach every skill and the core rules"
fi

if has_every_skill "$home/.claude-second/skills" &&
  has_every_skill "$home/.claude-data backup/skills" && gone "$home/.claude-data/skills"; then
  ok "every Claude Code account folder reaches every skill, and a folder without .claude.json is left alone"
else
  bad "every Claude Code account folder must reach every skill, and a folder without .claude.json must be left alone"
fi

# pi reads ~/.agents/skills itself. A second copy in its own folder would be a name clash.
if [ "$home/.pi/agent/AGENTS.md" -ef "$home/.agents/AGENTS.md" ] &&
  has_every_skill "$home/.agents/skills" && [ -z "$(ls -A "$home/.pi/agent/skills")" ]; then
  ok "pi reaches the core rules, and every skill only through the shared folder"
else
  bad "pi must reach the core rules, and every skill only through the shared folder"
fi

cp "$home/.agents/AGENTS.md" "$home/first"
if HOME="$home" ./install.sh >/dev/null && cmp -s "$home/first" "$home/.agents/AGENTS.md"; then
  ok "a second install changes nothing"
else
  bad "a second install must change nothing"
fi

echo "stale" >>"$home/.agents/AGENTS.md"
if HOME="$home" ./install.sh check >/dev/null 2>&1; then
  bad "check must fail when the installed text differs from the repo"
else
  ok "check fails when the installed text differs from the repo"
fi
cp "$home/first" "$home/.agents/AGENTS.md"

rm "$home/.claude-second/skills/cbro"
if HOME="$home" ./install.sh check >/dev/null 2>&1; then
  bad "check must fail when an account folder has lost its skill link"
else
  ok "check fails when an account folder has lost its skill link"
fi
HOME="$home" ./install.sh >/dev/null

link_a_skill_that_left() {
  local folder
  ln -s "$PWD/skills/left" "$home/.agents/skills/left"
  for folder in .claude .codex .claude-second; do
    ln -s "$home/.agents/skills/left" "$home/$folder/skills/left"
  done
}
link_a_skill_that_left
if HOME="$home" ./install.sh check >/dev/null 2>&1; then
  bad "check must fail when a skill that left the repo is still linked"
else
  ok "check fails when a skill that left the repo is still linked"
fi
if HOME="$home" ./install.sh >/dev/null && HOME="$home" ./install.sh check >/dev/null &&
  [ -z "$(find "$home" -name left)" ]; then
  ok "install removes the links of a skill that left the repo"
else
  bad "install must remove the links of a skill that left the repo"
fi
link_a_skill_that_left

# Uninstall must find the link even in a folder that has lost its .claude.json.
rm "$home/.claude-second/.claude.json"
if HOME="$home" ./install.sh uninstall >/dev/null && cmp -s "$home/original" "$home/.agents/AGENTS.md" &&
  has_no_link "$home/.agents/skills" "$home/.claude/skills" "$home/.codex/skills" \
    "$home/.claude-second/skills" "$home/.claude-data backup/skills"; then
  ok "uninstall restores the user's file and removes every skill link, also of a skill that left the repo"
else
  bad "uninstall must restore the user's file and remove every skill link, also of a skill that left the repo"
fi

mkdir -p "$home/.agents/skills/cbro"
if HOME="$home" ./install.sh >/dev/null 2>&1; then
  bad "install must refuse to replace a folder it did not create"
else
  ok "install refuses to replace a folder it did not create"
fi
rmdir "$home/.agents/skills/cbro"

rm "$home/.claude/CLAUDE.md"
echo "my own rules" >"$home/.claude/CLAUDE.md"
if HOME="$home" ./install.sh >/dev/null 2>&1; then
  bad "install must stop when an agent has its own instructions file"
else
  ok "install stops when an agent has its own instructions file"
fi

if command -v shellcheck >/dev/null; then
  if shellcheck install.sh test.sh; then
    ok "shellcheck"
  else
    bad "shellcheck"
  fi
else
  echo "skip  shellcheck is not installed"
fi

if [ "$failed" = 0 ]; then
  echo "All checks passed."
else
  echo "Some checks failed."
fi
exit "$failed"
