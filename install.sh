#!/usr/bin/env bash
# Puts cbro on this computer for Claude Code, Codex and pi.
#
#   ./install.sh            install or update
#   ./install.sh check      exit 1 if the computer does not match this repo
#   ./install.sh uninstall  remove what install added
#
# It adds one marked block to ~/.agents/AGENTS.md and links each skill into
# ~/.agents/skills, ~/.claude/skills and ~/.codex/skills, and into the skills
# folder of every other Claude Code account, such as ~/.claude-work. pi reads
# ~/.agents/skills by itself, so it needs no skill link. It never replaces a
# file or folder it did not create. Uninstall leaves ~/.claude/CLAUDE.md,
# ~/.codex/AGENTS.md and ~/.pi/agent/AGENTS.md alone, because other
# instructions may depend on them.
set -euo pipefail

repo="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
core="$repo/core.md"
agents_dir="$HOME/.agents"
agents_file="$agents_dir/AGENTS.md"
start_mark="<!-- cbro:start"
end_mark="<!-- cbro:end -->"

fail() {
  echo "cbro: $*" >&2
  exit 1
}

skill_names() {
  local dir
  for dir in "$repo"/skills/*/; do
    if [ -f "$dir/SKILL.md" ]; then basename "$dir"; fi
  done
}

# Homes of the agents that need a skill link of their own, one per line. Claude
# Code has one folder per account: ~/.claude, and every ~/.claude-* that holds a
# .claude.json. "agent_homes all" skips that test, so uninstall also finds the
# link in a folder that has lost its .claude.json.
agent_homes() {
  local home
  for home in "$HOME/.claude" "$HOME"/.claude-*/ "$HOME/.codex"; do
    home="${home%/}"
    case "$home" in
      "$HOME"/.claude-*) [ "${1:-}" = all ] || [ -f "$home/.claude.json" ] || continue ;;
    esac
    if [ -d "$home" ]; then echo "$home"; fi
  done
}

# Each agent reads its own file. Every one of them must lead to the shared file.
agent_files() {
  if [ -d "$HOME/.claude" ]; then echo "$HOME/.claude/CLAUDE.md"; fi
  if [ -d "$HOME/.codex" ]; then echo "$HOME/.codex/AGENTS.md"; fi
  if [ -d "$HOME/.pi/agent" ]; then echo "$HOME/.pi/agent/AGENTS.md"; fi
}

block() {
  echo "$start_mark (generated from $core by install.sh; edit that file) -->"
  awk 1 "$core" # awk ends the last line, so the end marker gets its own line
  echo "$end_mark"
}

# Prints the file without the cbro block and without trailing blank lines.
without_block() {
  local file="$1"
  [ -f "$file" ] || return 0
  local starts ends
  starts="$(grep -c "^$start_mark" "$file" || true)"
  ends="$(grep -c "^$end_mark\$" "$file" || true)"
  if [ "$starts" != "$ends" ] || [ "$starts" -gt 1 ]; then
    fail "$file has broken cbro markers ($starts start, $ends end). Fix it by hand."
  fi
  awk -v s="$start_mark" -v e="$end_mark" '
    index($0, s) == 1 { skip = 1; next }
    $0 == e           { skip = 0; next }
    !skip             { lines[++n] = $0 }
    END {
      while (n > 0 && lines[n] == "") n--
      for (i = 1; i <= n; i++) print lines[i]
    }' "$file"
}

wanted_agents_file() {
  local rest
  rest="$(without_block "$agents_file")"
  if [ -n "$rest" ]; then
    printf '%s\n\n' "$rest"
  fi
  block
}

# link <target> <link path>: create the link, or stop if something else is there.
link() {
  local target="$1" path="$2"
  if [ -L "$path" ]; then
    [ "$(readlink "$path")" = "$target" ] && return 0
    fail "$path is a link to $(readlink "$path"), not to $target. Remove it first."
  fi
  [ -e "$path" ] && fail "$path exists and cbro did not create it. Remove it first."
  mkdir -p "$(dirname "$path")"
  ln -s "$target" "$path"
  echo "linked  $path"
}

unlink_ours() {
  local target="$1" path="$2"
  if [ -L "$path" ] && [ "$(readlink "$path")" = "$target" ]; then
    rm "$path"
    echo "removed $path"
  fi
}

unlink_skill() {
  local name="$1" home
  while IFS= read -r home; do
    unlink_ours "$agents_dir/skills/$name" "$home/skills/$name"
  done < <(agent_homes all)
  unlink_ours "$repo/skills/$name" "$agents_dir/skills/$name"
}

gone_skill_names() {
  local path name
  for path in "$agents_dir"/skills/*; do
    name="$(basename "$path")"
    if [ "$(readlink "$path")" = "$repo/skills/$name" ] && ! [ -f "$path/SKILL.md" ]; then
      echo "$name"
    fi
  done
}

install() {
  [ -f "$core" ] || fail "missing $core"
  mkdir -p "$agents_dir/skills"
  [ -f "$agents_file" ] || : >"$agents_file"

  # Stop before changing anything if an agent has its own instructions file.
  local path
  for path in $(agent_files); do
    if [ -e "$path" ] && ! [ "$path" -ef "$agents_file" ]; then
      fail "$path is not a link to $agents_file. Move its text into $agents_file, delete it and run install again."
    fi
  done

  local name home
  while IFS= read -r name; do
    unlink_skill "$name"
  done < <(gone_skill_names)
  for name in $(skill_names); do
    link "$repo/skills/$name" "$agents_dir/skills/$name"
    while IFS= read -r home; do
      link "$agents_dir/skills/$name" "$home/skills/$name"
    done < <(agent_homes)
  done

  local new
  new="$(mktemp)"
  wanted_agents_file >"$new"
  if cmp -s "$new" "$agents_file"; then
    rm "$new"
  else
    cp "$agents_file" "$agents_file.previous"
    cat "$new" >"$agents_file"
    rm "$new"
    echo "wrote   $agents_file (the old text is in $agents_file.previous)"
  fi

  for path in $(agent_files); do
    if ! [ -e "$path" ]; then
      rm -f "$path"
      ln -s "$agents_file" "$path"
      echo "linked  $path"
    fi
  done
  echo "cbro is installed. Start a new agent session to load it."
}

check() {
  local bad=0 name home
  for name in $(skill_names); do
    if [ "$(readlink "$agents_dir/skills/$name" 2>/dev/null)" != "$repo/skills/$name" ]; then
      echo "not linked: $agents_dir/skills/$name"
      bad=1
    fi
    while IFS= read -r home; do
      if [ "$(readlink "$home/skills/$name" 2>/dev/null)" != "$agents_dir/skills/$name" ]; then
        echo "not linked: $home/skills/$name"
        bad=1
      fi
    done < <(agent_homes)
  done
  while IFS= read -r name; do
    echo "stale link: $agents_dir/skills/$name"
    bad=1
  done < <(gone_skill_names)
  if ! [ -f "$agents_file" ] || ! wanted_agents_file | cmp -s - "$agents_file"; then
    echo "out of date: the cbro block in $agents_file"
    bad=1
  fi
  local path
  for path in $(agent_files); do
    if ! [ "$path" -ef "$agents_file" ]; then
      echo "not linked: $path"
      bad=1
    fi
  done
  [ "$bad" = 0 ] && echo "cbro matches this repo."
  return "$bad"
}

uninstall() {
  local name
  while IFS= read -r name; do
    unlink_skill "$name"
  done < <(
    skill_names
    gone_skill_names
  )
  if [ -f "$agents_file" ] && grep -q "^$start_mark" "$agents_file"; then
    local rest
    rest="$(without_block "$agents_file")"
    if [ -n "$rest" ]; then
      printf '%s\n' "$rest" >"$agents_file"
    else
      : >"$agents_file"
    fi
    echo "removed the cbro block from $agents_file"
  fi
}

case "${1:-install}" in
  install) install ;;
  check) check ;;
  uninstall) uninstall ;;
  *) fail "usage: install.sh [install|check|uninstall]" ;;
esac
