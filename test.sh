#!/usr/bin/env bash
# Checks cbro's own rules: the size limits, the skill headers and the installer.
# Run it before every commit. CI runs it too.
set -uo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")" || exit 1

core_limit=5000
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

if [ -f "$home/.claude/skills/cbro/SKILL.md" ] && [ -f "$home/.codex/skills/cbro/SKILL.md" ] &&
  [ "$home/.claude/CLAUDE.md" -ef "$home/.agents/AGENTS.md" ] &&
  [ "$home/.codex/AGENTS.md" -ef "$home/.agents/AGENTS.md" ]; then
  ok "Claude Code and Codex both reach the skill and the core rules"
else
  bad "Claude Code and Codex must both reach the skill and the core rules"
fi

if [ -f "$home/.claude-second/skills/cbro/SKILL.md" ] &&
  [ -f "$home/.claude-data backup/skills/cbro/SKILL.md" ] && gone "$home/.claude-data/skills"; then
  ok "every Claude Code account folder reaches the skill, and a folder without .claude.json is left alone"
else
  bad "every Claude Code account folder must reach the skill, and a folder without .claude.json must be left alone"
fi

# pi reads ~/.agents/skills itself. A second copy in its own folder would be a name clash.
if [ "$home/.pi/agent/AGENTS.md" -ef "$home/.agents/AGENTS.md" ] &&
  [ -f "$home/.agents/skills/cbro/SKILL.md" ] && ! [ -e "$home/.pi/agent/skills/cbro" ]; then
  ok "pi reaches the core rules, and the skill only through the shared folder"
else
  bad "pi must reach the core rules, and the skill only through the shared folder"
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

# Uninstall must find the link even in a folder that has lost its .claude.json.
rm "$home/.claude-second/.claude.json"
if HOME="$home" ./install.sh uninstall >/dev/null && cmp -s "$home/original" "$home/.agents/AGENTS.md" &&
  gone "$home/.agents/skills/cbro" && gone "$home/.claude/skills/cbro" &&
  gone "$home/.claude-second/skills/cbro" && gone "$home/.claude-data backup/skills/cbro"; then
  ok "uninstall restores the user's file and removes the links"
else
  bad "uninstall must restore the user's file and remove the links"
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
