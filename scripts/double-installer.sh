#!/usr/bin/env bash
# Double Installer: release discovery and verified downloads.
# Goal (archived): https://github.com/densclub-rs/double/blob/double-installer-0.1.5-rc/goals/double-installer/double-installer.md
set -euo pipefail

# Release packaging verifies this value against the immutable release tag.
installer_version='0.1.19'

# Git Bash needs LF jq output, literal JSON string values and explicit native
# input filenames: MSYS conversion is unreliable for paths containing quotes.
case "${OSTYPE:-}" in
  msys*|cygwin*)
    jq() {
      local arg expect=0
      local args=()
      for arg in "$@"; do
        if [ "$expect" -eq 2 ]; then
          args+=("$arg"); expect=0
        elif [ "$expect" -eq 1 ]; then
          args+=("$arg"); expect=2
        elif [ "$arg" = --arg ]; then
          args+=("$arg"); expect=1
        elif [[ "$arg" == /* ]] && [ -e "$arg" ]; then
          args+=("$(cygpath -w "$arg")")
        else
          args+=("$arg")
        fi
      done
      MSYS2_ARG_CONV_EXCL='*' command jq --binary "${args[@]}"
    }
    ;;
esac

resolve_machine() {
  [ -z "$1" ] || [[ "$1" =~ ^[a-zA-Z0-9][a-zA-Z0-9-]*$ ]] || usage_error 'Invalid machine identifier.'
  case "$(printf '%s' "$1" | tr '[:upper:]' '[:lower:]')" in
    mog|m-o-g) printf '%s\n' machine-of-goals ;;
    moi|m-o-i) printf '%s\n' machine-of-ideas ;;
    mok|m-o-k) printf '%s\n' machine-of-knowledge ;;
    da|d-a) printf '%s\n' double-agent ;;
    *) printf '%s\n' "$1" ;;
  esac
}

machine_aliases() {
  cat <<'EOF'

Machine aliases:
  mog / m-o-g  -> machine-of-goals
  moi / m-o-i  -> machine-of-ideas
  mok / m-o-k  -> machine-of-knowledge
  da  / d-a    -> double-agent
Aliases for --machine are case-insensitive: MOG and M-O-G also work.
Full machine identifiers remain supported; the registry uses canonical names.
EOF
}

usage() {
  cat <<'EOF'
Double Installer

  double-installer.sh --version
  double-installer.sh help
  double-installer.sh explain
  double-installer.sh doctor
  double-installer.sh releases [--machine ID] [--channel stable|rc]
  double-installer.sh download --machine ID [--version VERSION] [--channel CHANNEL]
  double-installer.sh download [--all]   (all machines: stable -> rc)
  double-installer.sh install ...   (alias of download)
  double-installer.sh add --project [DIR] --machine ID [--agent codex|claude] [--version VERSION] [--channel CHANNEL] [--yes]
  double-installer.sh add --project [DIR] [--all] [--agent codex|claude] [--channel CHANNEL] [--yes]
  double-installer.sh dev --source DOUBLE_DIR --project [DIR] --machine ID [--agent codex|claude] [--yes]
  double-installer.sh dev --self [--yes]
  double-installer.sh remove --project [DIR] --machine ID [--yes]
  double-installer.sh status [--project [DIR]] [--json]
  double-installer.sh update --project [DIR] --machine ID [--channel CHANNEL] [--non-interactive]
  double-installer.sh update --project [DIR] [--all] [--channel CHANNEL] [--non-interactive]
  double-installer.sh update [--all] [--channel CHANNEL] [--non-interactive]
  double-installer.sh add --global [--agent codex|claude|antigravity] [--machine ID] [--channel CHANNEL] [--yes]
  double-installer.sh update --global [--agent codex|claude|antigravity] [--machine ID] [--channel CHANNEL]
  double-installer.sh remove --global --machine ID [--agent codex|claude|antigravity] [--yes]
  double-installer.sh update-all [--channel CHANNEL] [--non-interactive] [--backup-policy keep|delete|ask]
  double-installer.sh clean all|backups|cache [--machine ID] [--keep-latest] [--yes]
  double-installer.sh clean backups [--project [DIR]] [--machine ID] [--keep-latest] [--yes]
  double-installer.sh cron-add --schedule 'CRON EXPRESSION'
  double-installer.sh cron-remove
  double-installer.sh uninstall-all [--yes]

Use COMMAND --help or COMMAND --explain for detailed command guidance.
Bulk selection: one latest version per machine, stable then rc.
add lists detected agents and offers applicable dedicated integrations; decline keeps shared skills only.
Non-terminal input defaults to shared skills; --agent selects an explicit adapter.
add --global installs globally; update --global updates registered machines.
Download/install only cache packages; add integrates projects or global agents.
add automatically downloads missing releases; a separate download is optional.
Minimal flow: [doctor] -> releases -> add.
Local development: dev copies working machine directories and source styles without GitHub access.
add/update also synchronize the latest stable styles-* library release; custom/ is preserved.
Agent skills: ~/.agents/skills (shared), ~/.claude/skills (Claude Code),
~/.gemini/config/skills (global Antigravity).
CLAUDE_CONFIG_DIR overrides the Claude directory; foreign skills are preserved.

Default state root: ~/.local/state/double
DOUBLE_STATE_DIR overrides the state root for isolated tests.
Implemented: all listed commands.
Installation and usage instructions:
https://github.com/densclub-rs/double/blob/066bd419c649ca0fa20bc77d11fb21a54f35af97/knowledge/double-installer/double-installer.md
Project selection:
  --project [DIR]          Omit DIR to use the current directory.

Common automation options:
  --non-interactive         Never prompt; required consent needs --yes.
  --yes                    Approve consent for add/dev/remove/clean/uninstall-all.
  --backup-policy POLICY   add/dev/update/update-all: keep, delete, or ask (default).
                           Non-interactive defaults to keep; ask is incompatible.
                           --yes suppresses optional prompts and retains backups
                           unless --backup-policy delete is specified.

EOF
  machine_aliases
}


format_explanation() {
  local colored=false
  if [ -t 1 ] && [ "${TERM:-}" != dumb ] && [ -z "${NO_COLOR+x}" ]; then
    colored=true
  fi
  # Keep section spacing in every output mode; add colors only in terminals.
  awk -v colored="$colored" -v command_help="${1:-false}" '
    BEGIN {
      if (colored=="true") {
        esc=sprintf("%c",27); reset=esc "[0m"; heading=esc "[1;36m"
        synopsis=esc "[36m"; usage=esc "[32m"; option=esc "[33m"
      }
    }
    command_help=="true" {
      lines[NR]=$0
      if (/^  Usage:/) usage_start=NR
      next
    }
    in_usage && !/^         double-installer.sh/ {
      if ($0!="") print ""
      in_usage=0
    }
    /^[a-z][a-z-]*$/ {
      print heading $0 reset; synopsis_next=1; next
    }
    /^Double Installer/ || /^Command explanations:$/ {
      print heading $0 reset; next
    }
    synopsis_next {
      print synopsis $0 reset; synopsis_next=0; next
    }
    /^  Usage:/ {
      sub(/^  /, "")
      print ""; print usage $0 reset; in_usage=1; next
    }
    /^         double-installer.sh/ {
      sub(/^  /, "")
      print usage $0 reset; next
    }
    /^  double-installer.sh/ {
      print usage $0 reset; next
    }
    /^Use COMMAND/ {
      print synopsis $0 reset; next
    }
    /^[A-Z][A-Za-z ]*:/ {
      label=substr($0,1,index($0,":"))
      rest=substr($0,length(label)+1)
      gsub(/--[a-z][a-z-]*/, option "&" reset, rest)
      print synopsis label reset rest; next
    }
    { gsub(/--[a-z][a-z-]*/, option "&" reset); print }
    END {
      if (command_help!="true" || !usage_start) exit
      line=lines[usage_start]; sub(/^  Usage: /, "Usage: ", line)
      print usage line reset
      usage_end=usage_start+1
      while (lines[usage_end] ~ /^         double-installer.sh/) {
        line=lines[usage_end]; sub(/^         /, "       ", line)
        print usage line reset; usage_end++
      }
      print ""
      print synopsis lines[2] reset
      print ""
      for (i=3; i<=NR; i++) {
        if (i>=usage_start && i<usage_end) continue
        line=lines[i]; gsub(/--[a-z][a-z-]*/, option "&" reset, line)
        print line
      }
    }
  '
}

format_releases() {
  if [ ! -t 1 ] || [ "${TERM:-}" = dumb ] || [ -n "${NO_COLOR+x}" ];then
    cat
    return
  fi
  awk '
    BEGIN { FS=OFS="\t"; esc=sprintf("%c",27); reset=esc "[0m" }
    NR==1 { print esc "[1;36m" $0 reset; next }
    { color=($3=="stable" ? "32" : ($3=="rc" ? "33" : "35")); $3=esc "[" color "m" $3 reset; print }
  '
}

explain_command() {
  case "$1" in
    help)
      cat <<'EOF'
help
  Show the command synopsis, state directory and documentation link.
  Usage: double-installer.sh help
  For complete explanations use explain; for one command use COMMAND --help
  or COMMAND --explain. Help performs no downloads or installation changes.
EOF
      ;;
    explain)
      cat <<'EOF'
explain
  Explain the installer and every command, including selection rules and effects.
  Usage: double-installer.sh explain
  COMMAND --help and COMMAND --explain show only that command's explanation.
  These informational requests perform no network or installation operations.
EOF
      ;;
    doctor)
      cat <<'EOF'
doctor
  Report Bash, state root, required tools, optional cron and detected agents.
  Usage: double-installer.sh doctor
  Does not install dependencies or alter projects. Missing required tools cause
  a nonzero exit. Windows uses Git Bash; cron is optional.
  List Codex, Claude Code, Cursor, Copilot, Gemini CLI, OpenCode, Cascade/Windsurf
  and Pi with DETECTED/NOT FOUND and CLI/config/app evidence. Never launch agents
  or read credential contents. Config can outlive an uninstall; unknown locations
  can be missed. Detection does not verify authentication or skill loading, and
  does not enable new --agent adapters. Missing agents do not fail doctor.
  Terminal colors highlight results; NO_COLOR, TERM=dumb or redirection disable them.
EOF
      ;;
    releases)
      cat <<'EOF'
releases
  Query GitHub releases and list machine, version, channel and tag.
  Usage: double-installer.sh releases [--machine ID] [--channel stable|rc]
  Stable is the default. Select rc explicitly to list that channel.
  Uses the network; does not download archives or install machines.
  Terminal colors distinguish stable/rc; NO_COLOR, TERM=dumb or redirection
  disables styling and retains plain tab-separated output.
EOF
      ;;
    download|install)
      cat <<EOF
$1
  Download verified machine packages into the local installer cache.
  Usage: double-installer.sh $1 [--all]
         double-installer.sh $1 --machine ID [--version VERSION] [--channel stable|rc]
  With no options, or --all, choose one version per machine: prefer stable,
  otherwise rc; select the latest numeric version in that channel.
  Explicit --machine defaults to stable. --version selects a numeric version
  within the chosen channel. --all cannot combine with machine/version/channel.
  install is an alias of download; neither integrates machines into projects.
  Downloads come from GitHub releases. Verify SHA-256 and archive safety before
  caching. Bulk mode verifies and reuses cached packages; an explicit duplicate
  download is refused. Invalid cache entries are not silently overwritten.
EOF
      ;;
    add)
      cat <<'EOF'
add
  Install machine files and register skills with selected AI agents.
  Usage: double-installer.sh add --project [DIR] --machine ID [--agent codex|claude] [--version VERSION] [--channel stable|rc] [--yes]
         double-installer.sh add --project [DIR] [--all] [--agent codex|claude] [--channel stable|rc] [--yes]
         double-installer.sh add --global [--agent codex|claude|antigravity] [--machine ID] [--channel stable|rc] [--yes]
  Prefer stable, then rc; newest numeric version within that channel.
  --channel restricts selection; --version accepts an exact numeric version.
  Prerelease installation requires confirmation, even with explicit --channel.
  Found unregistered machine directories require separate adoption confirmation.
  Adoption backs up complete machine directories, replaces them and registers
  the published files. Other machines are preserved. add --yes approves these
  two confirmations for automation; it does not select all detected agents.
  Non-terminal input without --yes cannot authorize prerelease or adoption.
  No prior download is required: add downloads missing releases using the same
  verified mechanism as download, or reuses and revalidates a cached archive.
  Minimal flow: [doctor] -> releases -> add. releases helps choose the machine;
  add refreshes release selection itself and checks dependencies automatically.
  Without --agent, list detected agents and show the shared integration path.
  When dedicated integrations are available, ask whether to add the listed paths.
  No (the default) writes only DIR/.agents/skills or ~/.agents/skills globally.
  Yes also adds detected Claude Code and global Antigravity dedicated roots. Each operation is
  independent. No agents or non-terminal input selects shared skills only;
  --agent selects an explicit adapter without this list or prompt.
  --agent codex uses the same standard shared root; --agent claude explicitly
  creates DIR/.claude/skills or the global Claude skills root. Claude Code is not
  assumed to discover the shared root automatically. Omitted --machine (or
  --all) selects all available machines, preferring stable, then rc. Global skills live
  in ~/.agents/skills, ~/.claude/skills (CLAUDE_CONFIG_DIR overrides Claude),
  and ~/.gemini/config/skills for Antigravity. --agent antigravity is global only.
  Repeating add may attach/repair skills; existing payloads are not upgraded.
  Use update for upgrades. Download and verify packages; track payload and skills
  in the registry. Refuse foreign skill collisions. Agent operations are independent:
  failures roll back only that agent; retain payload and successful registrations,
  continue other agents, then return nonzero on any failure. Repeat add to retry
  integration without reinstalling/upgrading the machine payload.
EOF
      ;;
    dev)
      cat <<'EOF'
dev
  Copy a machine from a local Double working directory into a test project.
  Usage: double-installer.sh dev --source DOUBLE_DIR --project [DIR] --machine ID [--agent codex|claude] [--yes]
  Usage: double-installer.sh dev --self [--yes]
  Run --self from the Double checkout root to copy Double skills into
  .agents/skills and sync the local versioned styles/ library globally.
  Existing skill hardlinks become independent copies. Rerun to refresh.
  Use --yes to replace differing copies without a prompt. Keep custom/
  styles and unrelated skills. No network or machine installation is needed.
  The separate project requirement below applies only to --source.
  Copy all regular files under .double/<category>/<machine>/, including skills
  and support files, regardless of status or Git tracking. Other machines and
  user ideas/goals/knowledge are excluded. Source and project must be separate,
  non-nested directories. Links and special files are refused.
  No GitHub requests, release cache or version-knowledge changes are made.
  Register version development, channel dev and the absolute local source.
  Repeat dev to refresh the working copy, removing obsolete managed files.
  Back up an existing payload before replacement; unregistered directories
  require adoption confirmation (or --yes). Preserve foreign skill directories.
  Agent selection and independent skill registration follow add semantics.
  Project installations maintain a guarded AGENTS.md section and a CLAUDE.md import.
  update/update-all replace local development with a published stable or RC,
  preferring stable, regardless of its numeric version. With no eligible release
  keep the development copy. Published GitHub dev packages are ignored.
  Ordinary update never recopies the local source; run dev again to do that.
EOF
      ;;
    remove)
      cat <<'EOF'
remove
  Remove registered machine files and update the registry, preserving unrelated files.
  Project instruction sections are updated; user instructions and imports are preserved.
  Usage: double-installer.sh remove --project [DIR] --machine ID [--yes]
         double-installer.sh remove --global --machine ID [--agent codex|claude|antigravity] [--yes]
  Global removal with --agent detaches that agent; other connections retain the
  shared payload. Removing all connections also removes the global payload.
  Destructive removal requires confirmation or --yes. Cache and existing backups
  are separate; use clean backups or uninstall-all when appropriate.
EOF
      ;;
    status)
      cat <<'EOF'
status
  Show downloaded machine archives and all registered local/global installations.
  Usage: double-installer.sh status [--project [DIR]] [--json]
  Default output includes an archive table followed by projects with nested
  machine/version/channel lists, colored in terminals. NO_COLOR or TERM=dumb disables colors; redirected output is plain.
  --json emits one object: archives and installations arrays, with no headings
  or ANSI colors. Archive records contain machine, version, channel and archive.
  --project [DIR] shows only that project's registered installations, omitting
  the shared archive catalog. Omit DIR to use the current directory. In JSON
  project mode, archives is empty and installations is filtered to the project.
  Shows skill files hardlinked to .double/skills in the selected or current
  project. JSON includes a hardlinked_skills array when matches are found.
  Reads local state only; it neither queries GitHub nor rechecks archive hashes.
EOF
      ;;
    update)
      cat <<'EOF'
update
  Update registered project or global machines; use add for initial installation.
  Usage: double-installer.sh update --project [DIR] --machine ID [--channel stable|rc] [--non-interactive]
         double-installer.sh update --project [DIR] [--all] [--channel stable|rc] [--non-interactive]
         double-installer.sh update [--all] [--channel stable|rc] [--non-interactive]
         double-installer.sh update --global [--agent codex|claude|antigravity] [--machine ID] [--channel stable|rc] [--non-interactive]
  Project updates retain the recorded channel unless explicitly overridden.
  RC installations automatically promote to stable at the same or a newer version.
  Without --machine, or with --all, update every registered machine in the
  project and list available machines that can be added separately.
  Without --project or --global, update all registered project and global installations.
  Global selection defaults to stable, then rc. Only registered global
  machines are updated; --agent filters by an existing agent connection. It never
  discovers or registers new agents. Use add --global for new connections.
  Global payload lives in installer state; tracked skill entry points connect
  ~/.agents/skills (shared), ~/.claude/skills (Claude Code), and
  ~/.gemini/config/skills (Antigravity). CLAUDE_CONFIG_DIR
  overrides the Claude root. Foreign skills are preserved; collisions are refused.
  Download/verify newer packages, back up replaced files, then update the registry.
  Local development installations instead select stable, then RC by default,
  regardless of numeric version; no eligible release leaves the local copy intact.
  Published installations do not downgrade versions. Interactive updates offer backup cleanup;
  --non-interactive retains backups by default. --backup-policy delete removes
  newly created backups without prompting; keep retains them. Does not upgrade this installer script.
EOF
      ;;
    update-all)
      cat <<'EOF'
update-all
  Update every registered project and global machine installation.
  Group machines alphabetically, then visit their projects in path order.
  Show indented results per installation and a final success/failure summary.
  Usage: double-installer.sh update-all [--channel stable|rc] [--non-interactive]
  RC entries promote to stable at the same or a newer version. Other project
  entries retain their channel; global entries use stable -> rc
  unless --channel overrides it. Download verified updates, back up replacements
  and update registry records. Release installations never downgrade versions.
  Local development copies select stable, then RC, regardless of version.
  Continue across entries;
  any failed update causes a nonzero final exit.
  Does not update cache-only machines, add new machines/agents or upgrade the
  installer itself. --non-interactive keeps backups by default and never prompts.
  Use --backup-policy delete to delete newly created backups automatically,
  or --backup-policy keep to retain them. ask is interactive only.
EOF
      ;;
    clean)
      cat <<'EOF'
clean
  Remove installer backups, downloaded archives or both after one confirmation.
  Usage: double-installer.sh clean all|backups|cache [--machine ID] [--keep-latest] [--yes]
  Only clean backups accepts --project [DIR] (current directory if omitted).
  Cache is shared across projects. all selects both backups and cache.
  --keep-latest retains the newest backup per project and machine by metadata
  modification time, and the highest numeric version per machine and channel.
  Review paths and estimated disk usage before deletion. Use --yes to approve
  without a prompt. Installed machines, styles and cron jobs are unaffected.
EOF
      ;;
    backups-clean)
      cat <<'EOF'
backups-clean
  Compatibility alias for clean backups.
  Usage: double-installer.sh backups-clean [--project [DIR]] [--machine ID] [--yes]
  With no filters, select all owned backups. Show selected backups and require
  confirmation or --yes. Does not uninstall machines or clear downloaded archives.
EOF
      ;;
    cron-add)
      cat <<'EOF'
cron-add
  Register a user cron job for unattended updates of all registered installations.
  Usage: double-installer.sh cron-add --schedule 'CRON EXPRESSION'
  Use a numeric five-field expression, for example '0 9 * * *'. Requires crontab;
  Windows without cron supports manual updates instead. The job runs this script's
  update-all --non-interactive with the configured state root. Keep the script
  at its installed path. Preserve unrelated cron entries; manage only owned jobs.
EOF
      ;;
    cron-remove)
      cat <<'EOF'
cron-remove
  Remove this installer's owned cron entries and scheduling metadata.
  Usage: double-installer.sh cron-remove
  Preserve unrelated user cron jobs, machine installations, downloads and backups.
  Does not require cron when no owned scheduling metadata needs removal.
EOF
      ;;
    uninstall-all)
      cat <<'EOF'
uninstall-all
  Completely remove installer-owned integrations, cache, backups and cron jobs.
  Usage: double-installer.sh uninstall-all [--yes]
  Remove registered machines across projects and global agents, registry and owned
  installer state. Preserve unrelated project files, foreign skills and state
  owned by other Double components. Requires confirmation or --yes.
  Does not delete the installer script itself or system dependencies.
EOF
      ;;
    *) usage_error "Unknown command: $1" ;;
  esac
  case "$1" in
    releases|download|install|add|dev|remove|update|clean|backups-clean) machine_aliases ;;
  esac
}

explain_all() {
  cat <<'EOF'
Double Installer — detailed guide

A Bash installer for Linux, macOS and Windows (Git Bash). It discovers machine
packages from densclub-rs/double GitHub releases, verifies downloads, and manages
machine files in projects and global AI-agent integrations through a local registry.
State root: ~/.local/state/double; installer-owned data lives in its installer/
subdirectory. DOUBLE_STATE_DIR overrides the root for isolated environments.
Downloads alone do not install machines. Use add for project integration,
add --global for agent integration, and update-all for registered installations.
Updates save backups before replacing files; cleanup/removal preserves foreign files.
The installer does not update its own script. Network commands require curl;
JSON processing requires jq, and packages use tar and a SHA-256 utility.

Command explanations:
EOF
  local name
  for name in help explain doctor releases download install add dev remove status update update-all clean backups-clean cron-add cron-remove uninstall-all; do
    printf '\n';explain_command "$name"
  done
}

doctor_path() {
  detected_path="$1"
  # Environment directories can use native Windows drive-letter paths.
  case "$detected_path" in
    [a-zA-Z]:*)
      if command -v cygpath >/dev/null 2>&1;then
        detected_path=$(cygpath -u "$detected_path") || return 1
      fi ;;
  esac
}

doctor_agent() {
  local id="$1" label="$2" cli="$3" config="$4" evidence='' probe found='' detected_path
  shift 4
  for probe in $cli;do
    found=$(type -P "$probe" 2>/dev/null) || found=''
    if [ -n "$found" ];then evidence="${evidence}${evidence:+; }CLI: $found";fi
  done
  doctor_path "$config"
  if [ -d "$detected_path" ];then evidence="${evidence}${evidence:+; }config: $detected_path";fi
  # Remaining probes are known application paths, not generic editor launchers.
  for probe in "$@";do
    [ -n "$probe" ] || continue
    local probe_kind=app
    case "$probe" in config:*) probe_kind=config;probe=${probe#config:} ;; extension:*) probe_kind=extension;probe=${probe#extension:} ;; esac
    doctor_path "$probe"
    if [ -e "$detected_path" ];then evidence="${evidence}${evidence:+; }$probe_kind: $detected_path";fi
  done
  if [ -n "$evidence" ];then
    detected_agents+=("$id")
    printf '  %-12s  %-23s  %s%-10s%s  %s\n' "$id" "$label" "$doctor_ok" 'DETECTED' "$doctor_reset" "$evidence"
  elif [ "${agent_scan_mode:-all}" = all ];then
    printf '  %-12s  %-23s  %s%-10s%s  %s\n' "$id" "$label" "$doctor_warning" 'NOT FOUND' "$doctor_reset" '-'
  fi
}

doctor_agents() {
  local app_root='' user_apps='' win_apps='' extension
  local copilot_extensions=('')
  detected_agents=('')
  case "${OSTYPE:-}" in
    darwin*) app_root=/Applications;user_apps="$HOME/Applications" ;;
    msys*|cygwin*) [ -z "${LOCALAPPDATA:-}" ] || win_apps="$LOCALAPPDATA/Programs" ;;
  esac
  printf '\n%sAgent detection:%s\n' "$doctor_heading" "$doctor_reset"
  printf '%s  %-12s  %-23s  %-10s  %s%s\n' "$doctor_heading" 'ID' 'AGENT' 'STATUS' 'EVIDENCE' "$doctor_reset"
  doctor_agent codex 'Codex' 'codex' "${CODEX_HOME:-$HOME/.codex}" \
    "${app_root:+$app_root/Codex.app}" "${user_apps:+$user_apps/Codex.app}"
  doctor_agent claude 'Claude Code' 'claude' "${CLAUDE_CONFIG_DIR:-$HOME/.claude}"
  doctor_agent cursor 'Cursor' 'cursor-agent cursor' "$HOME/.cursor" \
    "${app_root:+$app_root/Cursor.app}" "${user_apps:+$user_apps/Cursor.app}" "${win_apps:+$win_apps/cursor/Cursor.exe}"
  for extension in "$HOME"/.vscode/extensions/github.copilot-* "$HOME"/.vscode-insiders/extensions/github.copilot-*;do
    [ ! -d "$extension" ] || copilot_extensions+=("extension:$extension")
  done
  doctor_agent copilot 'GitHub Copilot' 'copilot' "${COPILOT_HOME:-$HOME/.copilot}" "${copilot_extensions[@]}"
  doctor_agent gemini 'Gemini CLI' 'gemini' "$HOME/.gemini"
  doctor_agent antigravity 'Google Antigravity' 'agy antigravity' "$HOME/.gemini/antigravity" \
    "${app_root:+$app_root/Antigravity.app}" "${user_apps:+$user_apps/Antigravity.app}" \
    "${win_apps:+$win_apps/Antigravity/Antigravity.exe}" "config:$HOME/.gemini/antigravity-cli"
  doctor_agent opencode 'OpenCode' 'opencode' "${XDG_CONFIG_HOME:-$HOME/.config}/opencode"
  doctor_agent cascade 'Cascade / Windsurf' 'windsurf devin' "$HOME/.codeium/windsurf" \
    "${app_root:+$app_root/Windsurf.app}" "${user_apps:+$user_apps/Windsurf.app}" \
    "${app_root:+$app_root/Devin.app}" "${user_apps:+$user_apps/Devin.app}" \
    "${win_apps:+$win_apps/Windsurf/Windsurf.exe}" "config:${XDG_CONFIG_HOME:-$HOME/.config}/devin"
  doctor_agent pi 'Pi' 'pi' "${PI_CODING_AGENT_DIR:-$HOME/.pi/agent}"
  if [ "${agent_scan_mode:-all}" = all ];then
  printf 'Detection uses executable paths and existing directories/files; agents are never launched.\n'
  printf 'Config alone may be stale; NOT FOUND means no known local evidence, not confirmed absence.\n'
  printf 'Detection does not verify login, versions, skill support or skill loading.\n'
  printf 'Agent detection is independent of explicit adapters; shared integration is selected by default.\n'
  fi
}

doctor() {
  local tool missing=0 doctor_heading='' doctor_ok='' doctor_warning='' doctor_reset='' doctor_error='' doctor_error_reset=''
  if [ -t 1 ] && [ "${TERM:-}" != dumb ] && [ -z "${NO_COLOR+x}" ];then
    doctor_heading=$'\033[1;36m';doctor_ok=$'\033[32m';doctor_warning=$'\033[33m';doctor_reset=$'\033[0m'
    if [ -t 2 ];then doctor_error=$'\033[31m';doctor_error_reset=$doctor_reset;fi
  fi
  printf '%sBash:%s %s\n' "$doctor_heading" "$doctor_reset" "$BASH_VERSION"
  printf '%sState root:%s %s\n' "$doctor_heading" "$doctor_reset" "${DOUBLE_STATE_DIR:-$HOME/.local/state/double}"
  for tool in cat curl jq tar awk find sort uniq wc cp mv mkdir rm rmdir mktemp dirname tr cmp basename; do
    if { [ "$tool" = jq ] && type -P jq >/dev/null 2>&1; } || { [ "$tool" != jq ] && command -v "$tool" >/dev/null 2>&1; }; then
      printf '%sOK:%s %s\n' "$doctor_ok" "$doctor_reset" "$tool"
    else
      printf '%sMissing required dependency: %s%s\n' "$doctor_error" "$tool" "$doctor_error_reset" >&2
      missing=1
    fi
  done
  if command -v sha256sum >/dev/null 2>&1; then
    printf '%sSHA-256: sha256sum%s\n' "$doctor_ok" "$doctor_reset"
  elif command -v shasum >/dev/null 2>&1; then
    printf '%sSHA-256: shasum -a 256%s\n' "$doctor_ok" "$doctor_reset"
  else
    printf '%sMissing SHA-256 tool: install sha256sum or shasum.%s\n' "$doctor_error" "$doctor_error_reset" >&2
    missing=1
  fi
  if command -v crontab >/dev/null 2>&1; then
    printf '%sOptional cron: available (not modified)%s\n' "$doctor_ok" "$doctor_reset"
  else
    printf '%sOptional cron: unavailable; use interactive updates%s\n' "$doctor_warning" "$doctor_reset"
  fi
  doctor_agents
  return "$missing"
}


action_printf() {
  local level="$1" format="$2" color='' reset='' message label=''
  shift 2
  printf -v message "$format" "$@"
  case "${command_name:-}" in
    add|dev|update|update-all) ;;
    *) printf '%s' "$message";return ;;
  esac
  case "$level" in
    info) label='[INFO]' ;;
    success) label='[OK]' ;;
    warning) label='[WARN]' ;;
    error) label='[ERROR]';message=${message#Error: } ;;
  esac
  if [ "${action_colors:-false}" = true ] && [ -t 1 ];then
    case "$level" in
      info) color=$'\033[36m' ;;
      success) color=$'\033[32m' ;;
      warning) color=$'\033[33m' ;;
      error) color=$'\033[31m' ;;
    esac
    reset=$'\033[0m'
  fi
  printf '%s%s%s%s %s' "${action_indent:-}" "$color" "$label" "$reset" "$message"
}

# Stream child output directly so interactive prompts and terminal colors remain live.
update_all() {
  local group row machine_name project_path scope bold='' project_color='' reset=''
  local machines=0 checked=0 succeeded=0 failed=0 count
  local -a args
  export DOUBLE_INSTALLER_RELEASE_CATALOG="$work_dir/shared-releases.json"
  jq -c '.installations | group_by(.machine)[] | sort_by(.project)' "$registry" > "$work_dir/machine-groups" || fail 'Cannot group registered installations.'
  if [ ! -s "$work_dir/machine-groups" ];then
    action_printf warning 'No registered installations.\n';return 0
  fi
  if [ "${action_colors:-false}" = true ];then bold=$'\033[1;36m';project_color=$'\033[1;38;5;110m';reset=$'\033[0m';fi
  printf '%sUpdate all registered machines%s\n' "$bold" "$reset"
  while IFS= read -r group <&3;do
    machines=$((machines + 1))
    machine_name=$(printf '%s' "$group" | jq -r '.[0].machine')
    count=$(printf '%s' "$group" | jq 'length')
    printf '\n%s%s%s (%s installations)\n' "$bold" "$machine_name" "$reset" "$count"
    printf '%s' "$group" | jq -c '.[]' > "$work_dir/machine-installations"
    while IFS= read -r row <&4;do
      project_path=$(printf '%s' "$row" | jq -r .project)
      scope=$(printf '%s' "$row" | jq -r '.scope // "project"')
      if [ "$scope" = global ];then
        printf '  Global installation: %s\n' "$project_path"
      else
        printf '  %sProject: %s%s\n' "$project_color" "$project_path" "$reset"
      fi
      args=(update --project "$project_path" --machine "$machine_name")
      [ -z "$channel" ] || args+=(--channel "$channel")
      [ "$non_interactive" = false ] || args+=(--non-interactive)
      [ "${backup_policy:-ask}" = ask ] || args+=(--backup-policy "$backup_policy")
      checked=$((checked + 1))
      if DOUBLE_INSTALLER_NESTED_UPDATE=1 bash "$script_path" "${args[@]}";then
        succeeded=$((succeeded + 1))
      else
        failed=$((failed + 1))
        action_indent='    ' action_printf error 'Update failed; continuing with other installations.\n'
      fi
    done 4< "$work_dir/machine-installations"
  done 3< "$work_dir/machine-groups"
  printf '\nSummary: %s machines, %s installations checked\n' "$machines" "$checked"
  action_printf success '%s completed successfully (including already current).\n' "$succeeded"
  if [ "$failed" -gt 0 ];then action_printf error '%s failed.\n' "$failed";return 1;fi
}

fail() { action_printf error 'Error: %s\n' "$*" >&2; exit 1; }
usage_error() { action_printf error 'Error: %s\n' "$*" >&2; exit 2; }
work_dir=''
cache_staging=''
cache_pending=''
mutation_lock=''
transaction=''
transaction_project=''
transaction_kind=''
# Payload recovery always captures complete, bounded machine/skill directories.
machine_roots() {
  awk -F/ 'NF>=4 {print $1 "/" $2 "/" $3}' "$1" | LC_ALL=C sort -u
}

snapshot_directories() {
  local base="$1" roots="$2" dest="$3" root
  mkdir -p "$dest/old" || fail 'Cannot prepare directory snapshot.'
  cp "$roots" "$dest/roots" || fail 'Cannot record snapshot roots.'
  while IFS= read -r root;do
    [ -n "$root" ] || continue
    no_symlinks "$base/$root"
    if [ -e "$base/$root" ];then
      [ -d "$base/$root" ] || fail 'Machine root is not a directory.'
      # Do not traverse links or copy devices/FIFOs from a manually edited tree.
      [ -z "$(find "$base/$root" ! -type d ! -type f -print)" ] || fail 'Snapshot directory contains unsupported entries.'
      mkdir -p "$dest/old/$(dirname "$root")" || fail 'Cannot prepare directory snapshot parent.'
      cp -Rp -- "$base/$root" "$dest/old/$root" || fail 'Cannot preserve directory snapshot.'
    fi
  done < "$roots"
  printf 'complete\n' > "$dest/snapshot-complete"
}

restore_directories() {
  local base="$1" source="$2" root result=0
  while IFS= read -r root;do
    [ -n "$root" ] || continue
    rm -rf -- "$base/$root" || { result=1;continue; }
    if [ -d "$source/old/$root" ];then
      mkdir -p "$base/$(dirname "$root")" && cp -Rp -- "$source/old/$root" "$base/$root" || result=1
    fi
  done < "$source/roots"
  return "$result"
}

installation_consent() {
  local default_answer="${2:-N}" answer
  action_printf warning '%s\n' "$1"
  [ "${yes:-false}" = true ] && return 0
  [ "${non_interactive:-false}" = false ] || fail "Confirmation required; use --yes."
  [ -t 0 ] || fail "Installation requires confirmation; rerun interactively or use $command_name --yes."
  if [ "$default_answer" = Y ];then
    action_printf warning 'Continue? [Y/n] '
  else
    action_printf warning 'Continue? [y/N] '
  fi
  read -r answer || fail 'Installation cancelled.'
  answer="${answer:-$default_answer}"
  case "$answer" in y|Y|yes) ;; *) fail 'Installation cancelled.' ;; esac
}

cleanup() {
  local item rollback_failed=0
  if [ -n "$transaction" ]; then
    styles_restore || rollback_failed=1
    if [ -f "$transaction/snapshot-complete" ];then
      restore_directories "$transaction_project" "$transaction" || rollback_failed=1
      if [ -f "$transaction/directories" ];then
        LC_ALL=C sort -r "$transaction/directories" > "$transaction/prune"
        while IFS= read -r item;do
          [ -z "$item" ] || rmdir "$transaction_project/$item" 2>/dev/null || true
        done < "$transaction/prune"
      fi
    fi
    if [ -f "$transaction/external-paths" ];then
      local n=0
      while IFS= read -r item;do
        rm -rf -- "$item" || rollback_failed=1
        if [ -d "$transaction/external/$n" ];then
          mkdir -p "$(dirname "$item")" && cp -Rp -- "$transaction/external/$n" "$item" || rollback_failed=1
        fi
        n=$((n+1))
      done < "$transaction/external-paths"
    fi
    if [ -f "$transaction/instructions-ready" ];then
      for item in AGENTS CLAUDE;do
        if [ -f "$transaction/instructions/$item.md" ];then cp -p "$transaction/instructions/$item.md" "$transaction_project/$item.md" || rollback_failed=1
        else rm -f "$transaction_project/$item.md" || rollback_failed=1;fi
      done
    fi
    if [ -f "$transaction/registry-before.json" ];then
      cp -p "$transaction/registry-before.json" "$registry" || rollback_failed=1
    fi
    if [ "$transaction_kind" = integration ] && [ -f "$transaction/directories" ];then
      LC_ALL=C sort -r "$transaction/directories" > "$transaction/prune"
      while IFS= read -r item;do rmdir "$item" 2>/dev/null || true;done < "$transaction/prune"
    fi
    if [ "$rollback_failed" -eq 0 ]; then
      rm -rf -- "$transaction"
    else
      action_printf error 'Rollback incomplete; retained recovery data: %s\n' "$transaction" >&2
    fi
  fi
  [ -z "$mutation_lock" ] || rmdir "$mutation_lock" 2>/dev/null || true
  [ -z "$cache_staging" ] || rm -rf -- "$cache_staging"
  [ -z "$cache_pending" ] || rm -rf -- "$cache_pending"
  [ -z "$work_dir" ] || rm -rf -- "$work_dir"
}
trap cleanup EXIT
trap 'exit 130' INT
trap 'exit 143' TERM HUP

http_get() {
  # Curl errors include HTTP failures; response bodies never enter the cache.
  curl --fail --silent --show-error --location --proto '=https' \
    --proto-redir '=https' --connect-timeout 15 --max-time 120 \
    --retry 2 --output "$2" "$1" || fail 'GitHub request failed (network, HTTP error, or rate limit); retry later.'
}

# Cache only a complete, validated catalog for this invocation. Nested updates
# share their parent's temporary file; no persistent or stale fallback is used.
fetch_release_catalog() {
  local destination="$1" page=1 count
  local shared="${DOUBLE_INSTALLER_RELEASE_CATALOG:-}"
  if [ -f "$work_dir/all.json" ];then
    [ "$destination" = "$work_dir/all.json" ] || cp "$work_dir/all.json" "$destination" || return 1
    return 0
  fi
  if [ -n "$shared" ] && [ -f "$shared" ];then
    jq -e 'type == "array" and all(.[]; (.tag_name|type)=="string" and (.assets|type)=="array")' "$shared" >/dev/null || fail 'Invalid GitHub release response.'
    cp "$shared" "$work_dir/all.json" || return 1
  else
    printf '[]\n' > "$work_dir/catalog-pending.json"
    while :;do
      if ! curl --fail --silent --show-error --location --proto '=https' \
        --proto-redir '=https' --connect-timeout 15 --max-time 120 \
        --retry 2 --output "$work_dir/page.json" \
        "https://api.github.com/repos/densclub-rs/double/releases?per_page=100&page=$page";then
        return 1
      fi
      jq -e 'type == "array" and all(.[]; (.tag_name|type)=="string" and (.assets|type)=="array")' \
        "$work_dir/page.json" >/dev/null || fail 'Invalid GitHub release response.'
      count=$(jq 'length' "$work_dir/page.json")
      jq -s '.[0] + .[1]' "$work_dir/catalog-pending.json" "$work_dir/page.json" > "$work_dir/next.json" || return 1
      mv "$work_dir/next.json" "$work_dir/catalog-pending.json" || return 1
      [ "$count" -eq 100 ] || break
      page=$((page + 1))
    done
    mv "$work_dir/catalog-pending.json" "$work_dir/all.json" || return 1
    if [ -n "$shared" ];then
      cp "$work_dir/all.json" "$shared.pending" && mv "$shared.pending" "$shared" || return 1
    fi
  fi
  [ "$destination" = "$work_dir/all.json" ] || cp "$work_dir/all.json" "$destination" || return 1
  return 0
}

release_catalog() {
  fetch_release_catalog "$work_dir/all.json" || fail 'GitHub request failed (network, HTTP error, or rate limit); retry later.'
  jq --arg machine "$machine" --arg channel "$channel" '
    [ .[] | select(.draft == false)
      | . as $release
      | try (.tag_name | capture("^(?<machine>[a-z0-9][a-z0-9-]*)-(?<version>[0-9]+\\.[0-9]+\\.[0-9]+)(?:-(?<channel>rc))?$")) catch empty
      | .channel = (.channel // "stable")
      | select($channel == "all" or .channel == $channel)
      | select(.machine != "styles")
      | select($machine == "" or .machine == $machine)
      | select((.channel != "stable") or ($release.prerelease == false))
      | .tag = $release.tag_name | .assets = $release.assets
    ] | unique_by(.tag) | sort_by(.machine, (.version | split(".") | map(tonumber))) | reverse
  ' "$work_dir/all.json" > "$work_dir/catalog.json" || fail 'Cannot parse release catalog.'
}

validate_archive() {
  local archive="$1" member clean
  tar -tzf "$archive" > "$work_dir/members" || fail 'Invalid tar archive.'
  tar -tvzf "$archive" > "$work_dir/types" || fail 'Cannot inspect tar member types.'
  LC_ALL=C awk 'substr($0,1,1)!="-" && substr($0,1,1)!="d" {bad=1} END {exit bad}' \
    "$work_dir/types" || fail 'Archive contains links or special files.'
  [ -s "$work_dir/members" ] || fail 'Empty archive.'
  local files=0
  while IFS= read -r member; do
    clean="${member#./}"
    case "$clean" in
      /*|*\\*|../*|*/../*|*/..|*//*|./*|*/./*) fail 'Unsafe archive path.' ;;
    esac
    case "$clean" in .double|.double/|.double/*) ;; *) fail 'Archive path outside .double.' ;; esac
    case "$clean" in
      */) ;;
      *)
        # tar listings of directory names normally end in /; allow .double root.
        [ "$clean" != '.double' ] || continue
        case "$clean" in .double/*/"$machine"/*) ;; *) fail 'File outside selected machine scope.' ;; esac
        files=$((files + 1))
        ;;
    esac
  done < "$work_dir/members"
  [ "$files" -gt 0 ] || fail 'Archive has no machine files.'
}

download_release() {
  local selected tag archive url sum_url expected actual destination state_root
  selected=$(jq --arg version "$version" '[.[] | select($version=="" or .version==$version)][0] // empty' "$work_dir/catalog.json")
  [ -n "$selected" ] || fail "No published $channel release found for $machine${version:+ version $version}."
  tag=$(printf '%s' "$selected" | jq -r '.tag')
  archive="double-$tag.tar.gz"
  url=$(printf '%s' "$selected" | jq -r --arg name "$archive" '[.assets[] | select(.name==$name) | .browser_download_url] | if length==1 then .[0] else empty end')
  sum_url=$(printf '%s' "$selected" | jq -r '[.assets[] | select(.name=="SHA256SUMS.txt") | .browser_download_url] | if length==1 then .[0] else empty end')
  [ -n "$url" ] && [ -n "$sum_url" ] || fail 'Release lacks unique package/checksum assets.'
  case "$url" in "https://github.com/densclub-rs/double/releases/download/$tag/$archive") ;; *) fail 'Unexpected package URL.' ;; esac
  case "$sum_url" in "https://github.com/densclub-rs/double/releases/download/$tag/SHA256SUMS.txt") ;; *) fail 'Unexpected checksum URL.' ;; esac
  http_get "$url" "$work_dir/$archive"
  http_get "$sum_url" "$work_dir/SHA256SUMS.txt"
  expected=$(awk -v name="$archive" '$2==name || $2=="*"name {print $1}' "$work_dir/SHA256SUMS.txt")
  [[ "$expected" =~ ^[a-fA-F0-9]{64}$ ]] || fail 'Missing, duplicate, or invalid archive checksum.'
  if command -v sha256sum >/dev/null 2>&1; then
    actual=$(sha256sum "$work_dir/$archive" | awk '{print $1}')
  else
    actual=$(shasum -a 256 "$work_dir/$archive" | awk '{print $1}')
  fi
  [ "$(printf '%s' "$expected" | tr 'A-F' 'a-f')" = "$actual" ] || fail 'SHA-256 mismatch; package not cached.'
  validate_archive "$work_dir/$archive"
  state_root="${DOUBLE_STATE_DIR:-$HOME/.local/state/double}"
  destination="$state_root/installer/releases/$tag"
  # Immutable cache entries avoid races and preserve previously verified packages.
  [ ! -L "$state_root" ] && [ ! -L "$state_root/installer" ] && [ ! -L "$state_root/installer/releases" ] || fail 'State path is a symlink.'
  mkdir -p "$state_root/installer/releases"
  if [ -e "$destination" ] || [ -L "$destination" ]; then
    fail 'Release cache entry already exists; refusing to overwrite it.'
  fi
  local staged
  staged=$(mktemp -d "$state_root/installer/releases/.download.XXXXXX") || fail 'Cannot stage cache.'
  cache_staging="$staged"
  if ! cp "$work_dir/$archive" "$work_dir/SHA256SUMS.txt" "$staged/"; then
    rm -rf -- "$staged"; fail 'Cannot stage assets.'
  fi
  printf '%s\n' "$selected" > "$staged/release.json"
  # mkdir reservation prevents another downloader replacing the same entry.
  if ! mkdir "$destination"; then rm -rf -- "$staged"; fail 'Concurrent cache creation.'; fi
  cache_pending="$destination"
  if ! mv "$staged/"* "$destination/"; then
    rm -rf -- "$staged" "$destination"; fail 'Cache write failed.'
  fi
  rmdir "$staged"
  cache_staging=''
  cache_pending=''
  action_printf success 'Verified download: %s\n' "$destination/$archive"
}


# Reject symlinks anywhere in an existing path, including ancestor components.
no_symlinks() {
  local path="$1"
  while [ "$path" != / ] && [ "$path" != . ]; do
    [ ! -L "$path" ] || fail "Symlink path refused: $path"
    path=$(dirname "$path")
  done
}

state_init() {
  state_root="${DOUBLE_STATE_DIR:-$HOME/.local/state/double}"
  case "$state_root" in /*) ;; *) usage_error 'State directory must be absolute.' ;; esac
  no_symlinks "$state_root/installer"
  state="$state_root/installer"
  registry="$state/registry.json"
}

# The official library is shared state, independently versioned from machines.
styles_manifest_check() {
  local dir="$1" file digest actual allow_missing="${2:-false}"
  local format identity ids=' ' incomplete=false
  no_symlinks "$dir/manifest.json"
  [ -f "$dir/manifest.json" ] || fail 'Style manifest is missing.'
  jq -e '
    type=="object" and (.version|type)=="string" and
    (.version|test("^(0|[1-9][0-9]{0,8})\\.(0|[1-9][0-9]{0,8})\\.(0|[1-9][0-9]{0,8})$")) and
    (.files|type)=="object" and
    (.["style-format"]==2 or
      (((has("style-format")|not) or .["style-format"]==1) and (.files|has("double.md")))) and
    all(.files|to_entries[];
      (.key|test("^[a-z0-9][a-z0-9-]*\\.md$")) and
      (.value|type)=="string" and (.value|test("^[a-f0-9]{64}$")))
  ' "$dir/manifest.json" >/dev/null || fail 'Invalid style manifest or non-stable version.'
  format=$(jq -r '.["style-format"] // 1' "$dir/manifest.json")
  while IFS= read -r file;do
    no_symlinks "$dir/$file"
    if [ ! -e "$dir/$file" ] && [ "$allow_missing" = true ];then incomplete=true;continue;fi
    [ -f "$dir/$file" ] && [ -s "$dir/$file" ] || fail "Style file missing or empty: $file"
    LC_ALL=C grep -q '[^[:space:]]' "$dir/$file" || fail "Style file is whitespace-only: $file"
    digest=$(jq -r --arg f "$file" '.files[$f]' "$dir/manifest.json")
    if command -v sha256sum >/dev/null 2>&1;then actual=$(sha256sum "$dir/$file" | awk '{print $1}')
    else actual=$(shasum -a 256 "$dir/$file" | awk '{print $1}');fi
    [ "$digest" = "$actual" ] || fail "Style checksum mismatch: $file"
    if [ "$format" = 2 ];then
      identity=$(LC_ALL=C awk '
        { sub(/\r$/, "") }
        NR==1 { if ($0=="---") header=1; next }
        /^---$/ { closed=1; exit }
        /^id:/ { n++; sub(/^id:[ \t]*/, ""); sub(/[ \t]+$/, ""); id=$0; next }
        /^kind:/ { k++; if ($0 ~ /^kind:[ \t]*style[ \t]*$/) valid=1 }
        END { if (!header || !closed || n!=1 || k!=1 || !valid || id !~ /^[a-z][a-z0-9-]*$/) exit 1; print id }
      ' "$dir/$file") || fail "Invalid style identity: $file"
      case "$ids" in *" $identity "*) fail "Duplicate style ID: $identity" ;; esac
      ids="$ids$identity "
    fi
  done < <(jq -r '.files|keys[]' "$dir/manifest.json")
  if [ "$format" = 2 ] && [ "$incomplete" = false ];then
    case "$ids" in *' double '*) ;; *) fail 'Missing default style ID double.' ;; esac
  fi
}

styles_archive_check() {
  local archive="$1" member clean
  tar -tzf "$archive" > "$work_dir/style-members" || fail 'Invalid style archive.'
  tar -tvzf "$archive" > "$work_dir/style-types" || fail 'Cannot inspect style archive.'
  LC_ALL=C awk 'substr($0,1,1)!="-" && substr($0,1,1)!="d" {bad=1} END {exit bad}' \
    "$work_dir/style-types" || fail 'Style archive contains links or special files.'
  : > "$work_dir/style-files"
  while IFS= read -r member;do
    clean="${member#./}"
    case "$clean" in styles|styles/) continue ;; esac
    [[ "$clean" =~ ^styles/(manifest\.json|[a-z0-9][a-z0-9-]*\.md)$ ]] || fail 'Unsafe or foreign style archive path.'
    printf '%s\n' "$clean" >> "$work_dir/style-files"
  done < "$work_dir/style-members"
  [ -s "$work_dir/style-files" ] || fail 'Empty style archive.'
  [ "$(LC_ALL=C sort "$work_dir/style-files" | uniq -d | wc -l | tr -d ' ')" = 0 ] || fail 'Duplicate style archive paths.'
  grep -qx 'styles/manifest.json' "$work_dir/style-files" || fail 'Style archive lacks manifest.'
  [ ! -d "$work_dir/style-extracted" ] || rm -rf -- "$work_dir/style-extracted"
  mkdir "$work_dir/style-extracted"
  tar -xzf "$archive" -C "$work_dir/style-extracted" || fail 'Cannot extract styles.'
  styles_manifest_check "$work_dir/style-extracted/styles"
  { printf 'styles/manifest.json\n'; jq -r '.files|keys[]|"styles/"+.' "$work_dir/style-extracted/styles/manifest.json"; } | LC_ALL=C sort > "$work_dir/style-expected"
  LC_ALL=C sort "$work_dir/style-files" > "$work_dir/style-actual"
  cmp -s "$work_dir/style-expected" "$work_dir/style-actual" || fail 'Style archive inventory differs from manifest.'
}

styles_restore() {
  local file result=0
  [ -f "$transaction/styles/ready" ] || return 0
  while IFS= read -r file;do
    if [ -f "$transaction/styles/old/$file" ];then
      cp -p -- "$transaction/styles/old/$file" "$state_root/styles/$file" || result=1
    else
      rm -f -- "$state_root/styles/$file" || result=1
    fi
  done < "$transaction/styles/files"
  [ -f "$transaction/styles/root-existed" ] || rmdir "$state_root/styles" 2>/dev/null || true
  return "$result"
}

styles_apply() {
  local incoming="$1" target="$state_root/styles" old='' new comparison file missing=false
  styles_manifest_check "$incoming"
  new=$(jq -r .version "$incoming/manifest.json")
  no_symlinks "$target"
  if [ -e "$target/manifest.json" ] || [ -L "$target/manifest.json" ];then
    styles_manifest_check "$target" true
    old=$(jq -r .version "$target/manifest.json")
    comparison=$(jq -nr --arg a "$new" --arg b "$old" '
      ($a|split(".")|map(tonumber)) as $a | ($b|split(".")|map(tonumber)) as $b |
      if $a>$b then "newer" elif $a<$b then "older" else "equal" end')
    if [ "$comparison" = older ];then
      styles_manifest_check "$target"
      action_printf info 'Styles %s retained; incoming %s is older.\n' "$old" "$new"
      return 0
    fi
    if [ "$comparison" = equal ];then
      jq -S .files "$incoming/manifest.json" > "$work_dir/style-new-map"
      jq -S .files "$target/manifest.json" > "$work_dir/style-old-map"
      cmp -s "$work_dir/style-new-map" "$work_dir/style-old-map" || fail 'Same style version has different content; increment the library version.'
      while IFS= read -r file;do [ -f "$target/$file" ] || missing=true;done < <(jq -r '.files|keys[]' "$target/manifest.json")
      if [ "$missing" = false ];then action_printf info 'Styles %s already current.\n' "$old";return 0;fi
    fi
  fi
  # A newly managed filename must not overwrite an unregistered local file.
  while IFS= read -r file;do
    no_symlinks "$target/$file"
    if [ -e "$target/$file" ];then
      [ -n "$old" ] && jq -e --arg f "$file" '.files|has($f)' "$target/manifest.json" >/dev/null || fail "Unmanaged style destination exists: $file"
    fi
  done < <(jq -r '.files|keys[]' "$incoming/manifest.json")
  if [ -z "$transaction" ];then
    transaction=$(mktemp -d "$state/transactions/styles.XXXXXX");transaction_kind=styles;transaction_project="$project"
  fi
  mkdir -p "$transaction/styles/old"
  [ ! -d "$target" ] || : > "$transaction/styles/root-existed"
  { printf 'manifest.json\n';jq -r '.files|keys[]' "$incoming/manifest.json";[ -z "$old" ] || jq -r '.files|keys[]' "$target/manifest.json"; } | LC_ALL=C sort -u > "$transaction/styles/files"
  while IFS= read -r file;do
    no_symlinks "$target/$file"
    [ ! -e "$target/$file" ] || cp -p -- "$target/$file" "$transaction/styles/old/$file" || fail 'Cannot snapshot style library.'
  done < "$transaction/styles/files"
  mkdir -p "$target"
  : > "$transaction/styles/ready"
  while IFS= read -r file;do
    if [ "$file" = manifest.json ] || jq -e --arg f "$file" '.files|has($f)' "$incoming/manifest.json" >/dev/null;then
      cp -p -- "$incoming/$file" "$target/$file" || fail 'Cannot write style library; rolling back.'
    else
      rm -f -- "$target/$file" || fail 'Cannot remove obsolete official style; rolling back.'
    fi
  done < "$transaction/styles/files"
  styles_manifest_check "$target"
  action_printf success 'Styles %s installed globally; custom styles preserved.\n' "$new"
}

styles_transport_failure() {
  # Continue only with a verified existing library, or a historical machine
  # whose contracts predate styles. Modern first installs require the default.
  if [ -f "$state_root/styles/manifest.json" ];then
    styles_manifest_check "$state_root/styles"
    action_printf warning 'Style release unavailable; retaining verified installed styles.\n'
    return 0
  fi
  local contract="$project/.double/workflows/$machine/$machine-workflow.md"
  if [ -f "$contract" ] && grep -q '^## Style Application Protocol' "$contract";then
    fail 'Cannot obtain style release; the default style is required for this installation.'
  fi
  action_printf warning 'No style release available for this legacy installation.\n'
}

styles_sync() {
  work_dir=$(cd "$work_dir" && pwd -P)
  local tag ver url sum_url archive expected actual row
  if [ "$command_name" = dev ];then
    if [ -f "$source/styles/manifest.json" ];then styles_apply "$source/styles";else styles_transport_failure;fi
    return 0
  fi
  if ! fetch_release_catalog "$work_dir/styles-catalog";then
    styles_transport_failure;return 0
  fi
  row=$(jq -c '[.[]|select(.draft==false and .prerelease==false)|select(.tag_name|test("^styles-(0|[1-9][0-9]{0,8})\\.(0|[1-9][0-9]{0,8})\\.(0|[1-9][0-9]{0,8})$"))]|
    sort_by(.tag_name|ltrimstr("styles-")|split(".")|map(tonumber))|last // empty' "$work_dir/styles-catalog")
  [ -n "$row" ] || { styles_transport_failure;return 0; }
  tag=$(printf '%s' "$row"|jq -r .tag_name);ver="${tag#styles-}"
  archive="double-styles-$ver.tar.gz"
  url=$(printf '%s' "$row"|jq -r --arg n "$archive" '[.assets[]|select(.name==$n)|.browser_download_url]|if length==1 then .[0] else empty end')
  sum_url=$(printf '%s' "$row"|jq -r '[.assets[]|select(.name=="SHA256SUMS.txt")|.browser_download_url]|if length==1 then .[0] else empty end')
  [ "$url" = "https://github.com/densclub-rs/double/releases/download/$tag/$archive" ] &&
    [ "$sum_url" = "https://github.com/densclub-rs/double/releases/download/$tag/SHA256SUMS.txt" ] || fail 'Invalid style release assets or URLs.'
  for url in "$url" "$sum_url";do
    if ! curl --fail --silent --show-error --location --proto '=https' --proto-redir '=https' \
      --connect-timeout 15 --max-time 120 --retry 2 --output "$work_dir/${url##*/}" "$url";then
      styles_transport_failure;return 0
    fi
  done
  expected=$(awk -v n="$archive" '$2==n || $2=="*"n {print $1}' "$work_dir/SHA256SUMS.txt")
  [[ "$expected" =~ ^[a-fA-F0-9]{64}$ ]] || fail 'Invalid style archive checksum entry.'
  if command -v sha256sum >/dev/null 2>&1;then actual=$(sha256sum "$work_dir/$archive"|awk '{print $1}');else actual=$(shasum -a 256 "$work_dir/$archive"|awk '{print $1}');fi
  [ "$(printf '%s' "$expected"|tr A-F a-f)" = "$actual" ] || fail 'Style archive checksum mismatch.'
  styles_archive_check "$work_dir/$archive"
  [ "$(jq -r .version "$work_dir/style-extracted/styles/manifest.json")" = "$ver" ] || fail 'Style release tag and manifest version differ.'
  styles_apply "$work_dir/style-extracted/styles"
}

styles_finish_standalone() {
  if [ "$transaction_kind" = styles ] && [ -n "$transaction" ];then
    local done_styles="$transaction";transaction='';rm -rf -- "$done_styles"
  fi
}

registry_check() {
  [ -e "$registry" ] || return 0
  no_symlinks "$registry"
  jq -e '
    .schema_version == 1 and (.installations|type)=="array" and
    all(.installations[];
      (.project|type)=="string" and (.project|startswith("/")) and
      (.machine|type)=="string" and (.machine|test("^[a-z0-9][a-z0-9-]*$")) and
      (.files|type)=="array" and all(.files[]; type=="string" and (explode|all(. >= 32))) and
      (.directories|type)=="array" and all(.directories[]; type=="string") and
      (.version|type)=="string" and (.tag|type)=="string" and
      (.channel=="stable" or .channel=="rc" or .channel=="dev")) and
    all(.installations[]; .source == null or
      (.source.type=="development" and (.source.path|type)=="string" and
       (.source.path|startswith("/")) and (.source.path|explode|all(.>=32)) and
       .version=="development" and .tag=="local-development" and .channel=="dev")) and
    all(.installations[]; . as $r | (.integrations // []) as $i |
      ($i|type)=="array" and all($i[];
        (.agent=="shared" or .agent=="codex" or .agent=="claude" or .agent=="antigravity") and
        (.root|type)=="string" and (.root|startswith("/")) and .root!="/" and
        (if .agent=="antigravity" then ($r.scope=="global" and (.root|endswith("/config"))) else true end) and
        (.root|explode|all(.>=32)) and .file==("skills/"+$r.machine+"/SKILL.md") and
        (.directories|type)=="array" and (. as $a | all(.directories[];
          .==$a.root or .==($a.root+"/skills") or .==($a.root+"/skills/"+$r.machine) or
          ($a.agent=="antigravity" and ($a.root|endswith("/config")) and .==($a.root|rtrimstr("/config")))))) and
      ([$i[].agent]|length)==([$i[].agent]|unique|length)) and
    ([.installations[]|[.project,.machine]]|length) ==
    ([.installations[]|[.project,.machine]]|unique|length)
  ' "$registry" >/dev/null || fail 'Invalid installation registry; no project changes made.'
}

mutation_begin() {
  if [ -n "$mutation_lock" ]; then registry_check; return 0; fi
  no_symlinks "$state/transactions"
  mkdir -p "$state/transactions"
  mkdir "$state/mutation.lock" 2>/dev/null || fail 'Another operation or stale lock exists; inspect before retrying.'
  mutation_lock="$state/mutation.lock"
  no_symlinks "$state/registry.new"
  [ -z "$(find "$state/transactions" -mindepth 1 -maxdepth 1 -print)" ] || fail 'Unfinished transaction exists; inspect recovery data before retrying.'
  registry_check
  if [ ! -e "$registry" ]; then
    printf '{"schema_version":1,"installations":[]}\n' > "$state/registry.new" || fail 'Cannot stage registry update.'
    mv "$state/registry.new" "$registry" || fail 'Cannot commit registry update.'
  fi
}

project_init() {
  [ -d "$project" ] || usage_error 'Project must be an existing directory.'
  project=$(cd "$project" && pwd -P)
  case "$project" in *$'\n'*|*$'\r'*|*$'\t'*) usage_error 'Control characters in project paths are unsupported.' ;; esac
  [ "$project" != / ] || usage_error 'Filesystem root cannot be a project.'
  no_symlinks "$project/.double"
}

project_hardlinked_skills() {
  local base="$1" source relative agent target
  [ -d "$base/.double/skills" ] || return 0
  (no_symlinks "$base/.double/skills") 2>/dev/null || return 0
  while IFS= read -r -d '' source; do
    relative=${source#"$base/.double/skills/"}
    for agent in .agents .claude; do
      target="$base/$agent/skills/$relative"
      [ -f "$target" ] && [ "$source" -ef "$target" ] || continue
      (no_symlinks "$target") 2>/dev/null || continue
      jq -cn --arg project "$base" --arg source ".double/skills/$relative" \
        --arg path "$agent/skills/$relative" '{project:$project,source:$source,path:$path}' || return
    done
  done < <(find "$base/.double/skills" -type f -links +1 -print0)
}

# Project instructions are a separately owned, checksummed section. Refuse
# edited or malformed sections rather than guessing which user text to replace.
instruction_checksum() {
  if command -v sha256sum >/dev/null 2>&1;then sha256sum "$1" | awk '{print $1}'
  else shasum -a 256 "$1" | awk '{print $1}';fi
}

project_instructions_prepare() {
  local file name line terminated inside count checksum expected mode
  for name in AGENTS CLAUDE;do
    file="$project/$name.md";no_symlinks "$file"
    [ ! -e "$file" ] || [ -f "$file" ] || fail "$file is not a regular file."
    : > "$work_dir/$name.out"; : > "$work_dir/$name.body"
    inside=false;count=0;checksum=''
    if [ -f "$file" ];then
      while :;do
        line=''; if IFS= read -r line;then terminated=true;else terminated=false;[ -n "$line" ] || break;fi
        case "$line" in
          '<!-- Double project integration: begin -->')
            [ "$inside" = false ] && [ "$count" -eq 0 ] || fail "Ambiguous Double section in $file; no instructions changed."
            inside=true;count=1 ;;
          '<!-- Double project integration: end '*' -->')
            [ "$inside" = true ] || fail "Unexpected Double section end in $file."
            checksum=${line#'<!-- Double project integration: end '};checksum=${checksum%' -->'}
            [[ "$checksum" =~ ^[a-fA-F0-9]{64}$ ]] || fail "Invalid Double section checksum in $file."
            expected=$(instruction_checksum "$work_dir/$name.body")
            [ "$checksum" = "$expected" ] || fail "Modified Double section in $file; preserve and repair it manually."
            inside=false ;;
          *'<!-- Double project integration:'*) fail "Malformed Double section in $file; no instructions changed." ;;
          *) if [ "$inside" = true ];then printf '%s\n' "$line" >> "$work_dir/$name.body";else printf '%s' "$line" >> "$work_dir/$name.out"; [ "$terminated" = false ] || printf '\n' >> "$work_dir/$name.out";fi ;;
        esac
      done < "$file"
    fi
    [ "$inside" = false ] || fail "Unclosed Double section in $file; no instructions changed."
  done
}

project_instructions_sync() {
  local name list checksum item
  if jq -e --arg p "$project" --arg m "$machine" '.installations[] | select(.project==$p and .machine==$m and .scope=="global")' "$registry" >/dev/null;then return 0;fi
  project_instructions_prepare
  jq -r --arg p "$project" '.installations[] | select(.project==$p and (.scope // "project")=="project") | .machine' "$registry" | LC_ALL=C sort -u > "$work_dir/instruction-machines"
  if [ -s "$work_dir/instruction-machines" ];then
    cat > "$work_dir/AGENTS.body" <<'BODY'
## Double workflows

When working with an existing Double artifact, determine its provenance and state, load the corresponding installed skill below, and follow its workflow even if the user did not name the machine. If provenance becomes clear after choosing an approach, reconsider that choice before proposing next steps or changing the artifact.

If a machine, skill, or module needed for the requested work is missing, consult the Double repository identified by `double-repository` in the artifact's frontmatter. Use its documentation and the artifact's provenance to identify the component and its installation instructions. You may offer to install it and explain which part of the requested work it enables. Wait for the user's agreement before installing it.

For new material, use the user's intent and project rules; an isolated word alone does not activate a machine. An explicit user request to work outside a workflow takes priority. Reading an artifact or answering a factual question about it does not itself advance the machine to another stage.

Installed machines:
BODY
    while IFS= read -r item;do
      [ -f "$project/.double/skills/$item/SKILL.md" ] || fail "Installed skill missing: $project/.double/skills/$item/SKILL.md"
      printf -- '- %s: `.double/skills/%s/SKILL.md`\n' "$item" "$item" >> "$work_dir/AGENTS.body"
    done < "$work_dir/instruction-machines"
    # An existing user import belongs to the user and is never removed.
    if [ -f "$project/CLAUDE.md" ] && awk '/^[[:space:]]*@(\.\/)?AGENTS\.md[[:space:]]*$/ {found=1} END {exit !found}' "$work_dir/CLAUDE.out";then
      : > "$work_dir/CLAUDE.body"
    else
      printf '@AGENTS.md\n' > "$work_dir/CLAUDE.body"
    fi
    for name in AGENTS CLAUDE;do
      [ -s "$work_dir/$name.body" ] || continue
      if [ -s "$work_dir/$name.out" ] && [ "$(tail -c 1 "$work_dir/$name.out" | wc -l | tr -d ' ')" = 0 ];then printf '\n' >> "$work_dir/$name.out";fi
      checksum=$(instruction_checksum "$work_dir/$name.body")
      printf '<!-- Double project integration: begin -->\n' >> "$work_dir/$name.out"
      cat "$work_dir/$name.body" >> "$work_dir/$name.out"
      printf '<!-- Double project integration: end %s -->\n' "$checksum" >> "$work_dir/$name.out"
    done
  fi
  if [ -n "$transaction" ];then
    mkdir -p "$transaction/instructions"
    for name in AGENTS CLAUDE;do
      if [ -f "$project/$name.md" ];then cp -p "$project/$name.md" "$transaction/instructions/$name.md" || fail "Cannot snapshot $name.md.";fi
    done
    : > "$transaction/instructions-ready"
  fi
  for name in AGENTS CLAUDE;do
    if [ -e "$project/$name.md" ] || [ -s "$work_dir/$name.out" ];then
      cp "$work_dir/$name.out" "$project/$name.md" || fail "Cannot update $project/$name.md."
    fi
  done
}

inventory_check() {
  local file scope category owner rest
  while IFS= read -r file; do
    IFS=/ read -r scope category owner rest <<< "$file"
    [ "$scope" = .double ] && [ -n "$category" ] && [ "$owner" = "$machine" ] && [ -n "$rest" ] || fail 'Invalid machine directory scope.'
    case "$file" in .double/*/"$machine"/*) ;; *) fail 'Invalid managed inventory scope.' ;; esac
    case "$file" in /*|*\\*|*/../*|*/..|*/./*|*//*|*$'\t'*|*$'\r'*) fail 'Unsafe managed inventory path.' ;; esac
    no_symlinks "$project/$file"
  done < "$work_dir/files"
}

add_machine() {
  local cached tag archive row file dir created backup='' manual=false
  project_init
  state_init
  mutation_begin
  [ "${integration_scope:-project}" = global ] || project_instructions_prepare
  row=$(jq --arg p "$project" --arg m "$machine" '.installations[]|select(.project==$p and .machine==$m)' "$registry")
  if [ -n "$row" ];then
    printf '%s' "$row" | jq -r '.files[]' > "$work_dir/files"
    inventory_check
    while IFS= read -r file;do
      if [ ! -f "$project/$file" ];then
        if printf '%s' "$row" | jq -e '.source.type=="development"' >/dev/null;then
          fail 'Registered development machine is incomplete; run dev again with its source to restore it.'
        fi
        action_printf warning 'Registered machine is incomplete; restoring its published files: %s in %s\n' "$machine" "$project"
        repair_missing=true update_machine
        integrate_selected_agents
        return $?
      fi
    done < "$work_dir/files"
    styles_sync
  project_instructions_sync
  styles_finish_standalone
    action_printf info 'Machine already installed: %s in %s; integrating selected agents only.\n' "$machine" "$project"
    integrate_selected_agents
    return $?
  fi
  # Catalog remains authoritative for explicit channel/version selection.
  if [ -z "$channel" ] || [ "$channel" = all ];then
    channel=all;release_catalog
    jq --arg v "$version" '[.[]|select($v=="" or .version==$v)]' "$work_dir/catalog.json" > "$work_dir/eligible.json"
    row=$(jq 'sort_by([{stable:2,rc:1}[.channel],(.version|split(".")|map(tonumber))]) | last // empty' "$work_dir/eligible.json")
  else
    release_catalog
    row=$(jq --arg v "$version" '[.[]|select($v=="" or .version==$v)][0] // empty' "$work_dir/catalog.json")
  fi
  [ -n "$row" ] || fail 'No matching published machine release.'
  channel=$(printf '%s' "$row"|jq -r .channel)
  version=$(printf '%s' "$row"|jq -r .version)
  if [ "$channel" != stable ];then
    installation_consent "Selected prerelease: $machine $version ($channel)."
  fi
  printf '%s' "$row" | jq '[.]' > "$work_dir/catalog.json"
  tag=$(printf '%s' "$row" | jq -r '.tag')
  cached="$state/releases/$tag";archive="$cached/double-$tag.tar.gz"
  if [ ! -d "$cached" ];then
    action_printf info 'Release not cached; downloading: %s\n' "$tag"
    download_release
  else
    action_printf info 'Using cached release: %s\n' "$tag"
  fi
  no_symlinks "$archive"; no_symlinks "$cached/SHA256SUMS.txt"
  [ -f "$archive" ] && [ -f "$cached/SHA256SUMS.txt" ] || fail 'Incomplete cache entry.'
  local expected actual
  expected=$(awk -v name="double-$tag.tar.gz" '$2==name || $2=="*"name {print $1}' "$cached/SHA256SUMS.txt")
  [[ "$expected" =~ ^[a-fA-F0-9]{64}$ ]] || fail 'Invalid cached checksum.'
  if command -v sha256sum >/dev/null 2>&1; then actual=$(sha256sum "$archive" | awk '{print $1}'); else actual=$(shasum -a 256 "$archive" | awk '{print $1}'); fi
  [ "$(printf '%s' "$expected" | tr A-F a-f)" = "$actual" ] || fail 'Cached package checksum mismatch.'
  validate_archive "$archive"
  awk '!/\/$/ && $0!=".double" && $0!="./.double" {sub(/^\.\//, ""); print}' "$work_dir/members" > "$work_dir/files"
  [ "$(sort "$work_dir/files" | uniq -d | wc -l | tr -d ' ')" = 0 ] || fail 'Duplicate archive file paths.'
  inventory_check
  machine_roots "$work_dir/files" > "$work_dir/roots"
  # Include obsolete categories of the same manual machine, not other machines.
  for dir in "$project"/.double/*/"$machine";do
    [ ! -e "$dir" ] && [ ! -L "$dir" ] && continue
    no_symlinks "$dir"
    [ -d "$dir" ] || fail 'Manual machine root is not a directory.'
    printf '%s\n' "${dir#"$project/"}" >> "$work_dir/roots"
    manual=true
  done
  LC_ALL=C sort -u "$work_dir/roots" > "$work_dir/roots.sorted"
  mv "$work_dir/roots.sorted" "$work_dir/roots"
  if [ "$manual" = true ];then
    installation_consent "Unregistered machine found: $machine in $project. Back up and replace its directories?" Y
    no_symlinks "$state/backups";mkdir -p "$state/backups"
    backup=$(mktemp -d "$state/backups/backup.XXXXXX")
    jq -n --arg p "$project" --arg m "$machine" '{project:$p,machine:$m,source:"manual"}' > "$backup/installation.json"
    snapshot_directories "$project" "$work_dir/roots" "$backup"
    printf 'complete\n' > "$backup/complete"
    action_printf warning 'Manual machine directory backup: %s\n' "$backup"
  fi
  mkdir "$work_dir/unpacked"
  tar -xzf "$archive" -C "$work_dir/unpacked" || fail 'Cannot extract validated package.'
  transaction=$(mktemp -d "$state/transactions/add.XXXXXX")
  transaction_project="$project"
  snapshot_directories "$project" "$work_dir/roots" "$transaction"
  transaction_kind=add
  cp -p "$registry" "$transaction/registry-before.json" || fail 'Cannot preserve installation registry.'
  : > "$transaction/written"; : > "$transaction/directories"
  cp "$work_dir/files" "$transaction/files"
  jq -n --arg p "$project" --arg m "$machine" '{operation:"add",project:$p,machine:$m}' > "$transaction/operation.json"
  if [ "$manual" = true ];then
    while IFS= read -r dir;do rm -rf -- "$project/$dir" || fail 'Cannot replace manual machine directory.';done < "$work_dir/roots"
  fi
  while IFS= read -r file; do
    dir=$(dirname "$file"); created=''
    while [ "$dir" != . ] && [ ! -d "$project/$dir" ]; do
      created="$dir"$'\n'"$created";dir=$(dirname "$dir")
    done
    printf '%s' "$created" >> "$transaction/directories"
    mkdir -p "$project/$(dirname "$file")"
    printf '%s\n' "$file" >> "$transaction/written"
    cp -p -- "$work_dir/unpacked/$file" "$project/$file" || fail 'Installation write failed.'
  done < "$work_dir/files"
  jq -Rn '[inputs]' < "$work_dir/files" > "$work_dir/files.json"
  sort -u "$transaction/directories" | jq -Rn '[inputs|select(length>0)]' > "$work_dir/created.json"
  # Every installation remembers shared directories created by this installer,
  # so the final removal can prune them irrespective of machine removal order.
  jq --arg p "$project" --slurpfile d "$work_dir/created.json" \
    '([$d[0][]] + [.installations[]|select(.project==$p)|.directories[]])|unique' \
    "$registry" > "$work_dir/dirs.json"
  jq --arg p "$project" --arg m "$machine" --arg tag "$tag" --arg c "$channel" \
    --arg v "$(printf '%s' "$row"|jq -r .version)" --slurpfile f "$work_dir/files.json" --slurpfile d "$work_dir/dirs.json" \
    '.installations += [{project:$p,machine:$m,version:$v,tag:$tag,channel:$c,files:$f[0],directories:$d[0]}]' \
    "$registry" > "$state/registry.new" || fail 'Cannot stage registry update.'
  mv "$state/registry.new" "$registry" || fail 'Cannot commit registry update.'
  if [ "${integration_scope:-project}" = global ];then
    jq --arg p "$project" --arg m "$machine" '(.installations[]|select(.project==$p and .machine==$m)).scope="global"' "$registry" > "$state/registry.new" || fail 'Cannot stage registry update.'
    mv "$state/registry.new" "$registry" || fail 'Cannot commit registry update.'
  fi
  styles_sync
  project_instructions_sync
  styles_finish_standalone
  local done_transaction="$transaction";transaction=''
  rm -rf -- "$done_transaction"
  action_printf success 'Installed %s in %s (%s)\n' "$machine" "$project" "$tag"
  offer_backup_cleanup "$backup"
  integrate_selected_agents
}

# Local development uses the same bounded ownership, snapshots and independent
# agent transactions as release installation, without inventing a release cache.
dev_self() {
  local project="$PWD" source root file relative target tmp machine
  project_init
  source="$project"
  root="$source/.double/skills"
  no_symlinks "$root"
  [ -d "$root" ] && [ -f "$source/styles/manifest.json" ] ||
    usage_error 'Run dev --self from the Double checkout root.'
  state_init
  [ "$state_root" != "$source" ] || fail 'Global state must be separate from the checkout root.'
  mutation_begin
  styles_manifest_check "$source/styles"
  : > "$work_dir/skills"
  for machine in double-agent machine-of-ideas machine-of-goals machine-of-knowledge;do
    no_symlinks "$root/$machine"
    [ -f "$root/$machine/SKILL.md" ] || fail "Missing skill: $machine"
    find "$root/$machine" ! -type d -print0 >> "$work_dir/skills"
  done
  for file in "$root/skills.md" "$root/machine-of-goals.md";do
    if [ -e "$file" ] || [ -L "$file" ];then printf '%s\0' "$file" >> "$work_dir/skills";fi
  done
  : > "$work_dir/refresh"
  while IFS= read -r -d '' file;do
    [ -f "$file" ] && [ ! -L "$file" ] || fail "Expected regular skill file: $file"
    relative=${file#"$root/"}
    target="$project/.agents/skills/$relative"
    no_symlinks "$target"
    if [ -e "$target" ];then
      [ -f "$target" ] || fail "Expected regular destination: $target"
      if cmp -s "$file" "$target";then
        [ "$file" -ef "$target" ] || continue
      else
        installation_consent "Replace local skill copy: $relative?"
      fi
    fi
    printf '%s\0' "$relative" >> "$work_dir/refresh"
  done < "$work_dir/skills"
  styles_sync
  while IFS= read -r -d '' relative;do
    target="$project/.agents/skills/$relative"
    mkdir -p "$(dirname "$target")"
    # Replace the directory entry, never write through a previous hardlink.
    tmp=$(mktemp "$target.XXXXXX")
    if ! cp -p "$root/$relative" "$tmp" || ! mv -f "$tmp" "$target";then
      rm -f "$tmp"
      fail "Cannot refresh $relative; rerun dev --self after correcting the error."
    fi
  done < "$work_dir/refresh"
  styles_finish_standalone
  action_printf success 'Double skill copies refreshed in %s/.agents/skills.\n' "$project"
}

dev_machine() {
  local dir file root installed backup='' manual=false created transaction_done result=0
  project_init
  [ -d "$source" ] || usage_error 'Source must be an existing Double directory.'
  source=$(cd "$source" && pwd -P)
  case "$source" in *$'\n'*|*$'\r'*|*$'\t'*) usage_error 'Control characters in source paths are unsupported.' ;; esac
  [ "$source" != / ] || usage_error 'Filesystem root cannot be a source.'
  case "$project/" in "$source/"*) usage_error 'Source and project must be separate, non-nested directories.' ;; esac
  case "$source/" in "$project/"*) usage_error 'Source and project must be separate, non-nested directories.' ;; esac
  no_symlinks "$source/.double"
  [ -d "$source/.double" ] || usage_error 'Source has no .double directory.'
  : > "$work_dir/new-files"
  for dir in "$source"/.double/*/"$machine";do
    [ ! -e "$dir" ] && [ ! -L "$dir" ] && continue
    no_symlinks "$dir"
    [ -d "$dir" ] || fail 'Source machine root is not a directory.'
    [ -z "$(find "$dir" ! -type d ! -type f -print)" ] || fail 'Source contains links or special entries.'
    [ -z "$(find "$dir" -name $'*\n*' -print)" ] || fail 'Line breaks in source filenames are unsupported.'
    root=${dir#"$source/"}
    (cd "$source" && find "$root" -type f -print) >> "$work_dir/new-files" || fail 'Cannot inventory local machine.'
  done
  [ -s "$work_dir/new-files" ] || fail 'No local files for the selected machine.'
  LC_ALL=C sort "$work_dir/new-files" > "$work_dir/files"
  inventory_check
  cp "$work_dir/files" "$work_dir/new-files"
  # Stage the complete source before any destination mutation.
  mkdir "$work_dir/unpacked"
  while IFS= read -r file;do
    mkdir -p "$work_dir/unpacked/$(dirname "$file")"
    cp -p -- "$source/$file" "$work_dir/unpacked/$file" || fail 'Cannot stage local machine file.'
  done < "$work_dir/new-files"
  [ -f "$work_dir/unpacked/.double/skills/$machine/SKILL.md" ] ||
    [ -f "$work_dir/unpacked/.double/workflows/$machine/$machine-workflow.md" ] ||
    fail 'Local machine has no skill/workflow entry point.'
  state_init;mutation_begin
  installed=$(jq --arg p "$project" --arg m "$machine" '.installations[]|select(.project==$p and .machine==$m)' "$registry")
  : > "$work_dir/files"
  if [ -n "$installed" ];then
    integration_check "$installed"
    printf '%s' "$installed" | jq -r '.files[]' > "$work_dir/files"
    inventory_check
    while IFS= read -r file;do
      if [ -e "$project/$file" ];then
        jq -e --arg f "$file" '.files|index($f)!=null' <<< "$installed" >/dev/null || fail "Unowned destination exists: $file"
        [ -f "$project/$file" ] || fail 'Managed destination is not a regular file.'
      fi
    done < "$work_dir/new-files"
  fi
  cat "$work_dir/files" "$work_dir/new-files" > "$work_dir/all-files"
  machine_roots "$work_dir/all-files" > "$work_dir/roots"
  if [ -z "$installed" ];then
    for dir in "$project"/.double/*/"$machine";do
      [ ! -e "$dir" ] && [ ! -L "$dir" ] && continue
      no_symlinks "$dir"
      [ -d "$dir" ] || fail 'Manual machine root is not a directory.'
      printf '%s\n' "${dir#"$project/"}" >> "$work_dir/roots"
      manual=true
    done
    if [ "$manual" = true ];then
      installation_consent "Unregistered machine found: $machine in $project. Back up and replace its directories?" Y
    fi
  fi
  LC_ALL=C sort -u "$work_dir/roots" > "$work_dir/roots.sorted"
  mv "$work_dir/roots.sorted" "$work_dir/roots"
  if [ -n "$installed" ] || [ "$manual" = true ];then
    no_symlinks "$state/backups";mkdir -p "$state/backups"
    backup=$(mktemp -d "$state/backups/backup.XXXXXX")
    if [ -n "$installed" ];then printf '%s\n' "$installed" > "$backup/installation.json"
    else jq -n --arg p "$project" --arg m "$machine" '{project:$p,machine:$m,source:"manual"}' > "$backup/installation.json";fi
    snapshot_directories "$project" "$work_dir/roots" "$backup"
    printf 'complete\n' > "$backup/complete"
    action_printf info 'Machine directory backup: %s\n' "$backup"
  fi
  project_instructions_prepare
  transaction=$(mktemp -d "$state/transactions/dev.XXXXXX")
  transaction_project="$project";transaction_kind=dev
  snapshot_directories "$project" "$work_dir/roots" "$transaction"
  cp -p "$registry" "$transaction/registry-before.json" || fail 'Cannot preserve installation registry.'
  : > "$transaction/directories"
  if [ "$manual" = true ];then
    while IFS= read -r dir;do rm -rf -- "$project/$dir" || fail 'Cannot replace manual machine directory.';done < "$work_dir/roots"
  else
    while IFS= read -r file;do rm -f -- "$project/$file" || fail 'Cannot remove previous file.';done < "$work_dir/files"
  fi
  while IFS= read -r file;do
    dir=$(dirname "$file");created=''
    while [ "$dir" != . ] && [ ! -d "$project/$dir" ];do
      created="$dir"$'\n'"$created";dir=$(dirname "$dir")
    done
    printf '%s' "$created" >> "$transaction/directories"
    mkdir -p "$project/$(dirname "$file")"
    cp -p -- "$work_dir/unpacked/$file" "$project/$file" || fail 'Development write failed; rolling back.'
  done < "$work_dir/new-files"
  jq -Rn '[inputs]' < "$work_dir/new-files" > "$work_dir/files.json"
  sort -u "$transaction/directories" | jq -Rn '[inputs|select(length>0)]' > "$work_dir/created.json"
  jq --arg p "$project" --slurpfile d "$work_dir/created.json" \
    '([$d[0][]] + [.installations[]|select(.project==$p)|.directories[]])|unique' "$registry" > "$work_dir/dirs.json"
  jq --arg p "$project" --arg m "$machine" --arg source "$source" \
    --slurpfile f "$work_dir/files.json" --slurpfile d "$work_dir/dirs.json" '
    ([.installations[]|select(.project==$p and .machine==$m)][0] // {project:$p,machine:$m}) as $old |
    .installations = ([.installations[]|select(.project!=$p or .machine!=$m)] +
      [$old + {version:"development",tag:"local-development",channel:"dev",scope:"project",
        source:{type:"development",path:$source},files:$f[0],directories:$d[0]}])
  ' "$registry" > "$state/registry.new" || fail 'Cannot stage development registration.'
  mv "$state/registry.new" "$registry" || fail 'Cannot commit development registration.'
  styles_sync
  project_instructions_sync
  styles_finish_standalone
  transaction_done="$transaction";transaction='';rm -rf -- "$transaction_done"
  action_printf success 'Installed %s in %s (development from %s)\n' "$machine" "$project" "$source"
  offer_backup_cleanup "$backup"
  # Refresh old adapters and retain their independent failure results.
  refresh_integrations || result=1
  integrate_selected_agents || result=1
  return "$result"
}

remove_machine() {
  local row file dir
  project_init;state_init;mutation_begin
  row=$(jq --arg p "$project" --arg m "$machine" '.installations[]|select(.project==$p and .machine==$m)' "$registry")
  [ -n "$row" ] || fail 'Machine is not registered in this project.'
  printf '%s' "$row" | jq -r '.files[]' > "$work_dir/files"
  inventory_check
  printf 'Remove %s from %s\n' "$machine" "$project"
  if [ "$yes" != true ]; then
    local answer
    [ "${non_interactive:-false}" = false ] || fail 'Removal requires confirmation; use --yes.'
    [ -t 0 ] || fail 'Removal requires confirmation; use --yes.'
    printf 'Continue? [y/N] '; read -r answer
    case "$answer" in y|Y|yes) ;; *) fail 'Removal cancelled.' ;; esac
  fi
  [ "$(printf '%s' "$row" | jq -r '.scope // "project"')" = global ] || project_instructions_prepare
  # Detach each agent independently; keep payload if any detach needs a retry.
  if ! detach_registered_agents "$row";then return 1;fi
  mutation_begin
  row=$(jq --arg p "$project" --arg m "$machine" '.installations[]|select(.project==$p and .machine==$m)' "$registry")
  # Prepare complete rollback copies before deleting anything.
  local backup
  backup=$(mktemp -d "$state/transactions/remove.XXXXXX")
  cp "$work_dir/files" "$backup/files"
  jq -n --arg p "$project" --arg m "$machine" '{operation:"remove",project:$p,machine:$m}' > "$backup/operation.json"
  machine_roots "$work_dir/files" > "$work_dir/roots"
  snapshot_directories "$project" "$work_dir/roots" "$backup"
  transaction="$backup";transaction_project="$project";transaction_kind=remove
  cp -p "$registry" "$transaction/registry-before.json" || fail 'Cannot preserve installation registry.'
  remove_integrations "$row"
  while IFS= read -r file; do rm -f -- "$project/$file" || fail 'Removal failed.'; done < "$work_dir/files"
  jq --arg p "$project" --arg m "$machine" '.installations |= map(select(.project!=$p or .machine!=$m))' "$registry" > "$state/registry.new" || fail 'Cannot stage registry update.'
  mv "$state/registry.new" "$registry" || fail 'Cannot commit registry update.'
  if [ "$(printf '%s' "$row" | jq -r '.scope // "project"')" != global ];then project_instructions_sync;fi
  local done_transaction="$transaction";transaction=''
  rm -rf -- "$done_transaction"
  printf '%s' "$row" | jq -r '.directories[]' | LC_ALL=C sort -r > "$work_dir/dirs"
  while IFS= read -r dir; do
    case "$dir" in .double|.double/*) ;; *) continue ;; esac
    case "$dir" in *..*|*\\*) continue ;; esac
    no_symlinks "$project/$dir"
    rmdir "$project/$dir" 2>/dev/null || true
  done < "$work_dir/dirs"
  prune_integrations "$row"
  printf 'Removed %s from %s\n' "$machine" "$project"
}


offer_backup_cleanup() {
  local backup="$1" answer
  [ -n "$backup" ] || return 0
  case "${backup_policy:-ask}" in
    delete) rm -rf -- "$backup" || fail 'Backup cleanup failed.';return 0 ;;
    keep) return 0 ;;
  esac
  if [ "${non_interactive:-false}" = false ] && [ "${yes:-false}" = false ] && [ -t 0 ];then
    action_printf warning 'Delete this backup? [Y/n] '
    if read -r answer;then
      case "$answer" in ''|y|Y|yes) rm -rf -- "$backup" ;; esac
    fi
  fi
  return 0
}

confirm_action() {
  local answer
  [ "$yes" = true ] && return 0
  [ "${non_interactive:-false}" = false ] || fail "Confirmation required; use --yes."
  [ -t 0 ] || fail 'Confirmation required; use --yes.'
  printf 'Continue? [y/N] '; read -r answer
  case "$answer" in y|Y|yes) ;; *) fail 'Cancelled.' ;; esac
}

update_machine() {
  local installed row tag cached archive expected actual file dir backup transaction_done development=false
  project_init;state_init;mutation_begin
  installed=$(jq --arg p "$project" --arg m "$machine" '.installations[]|select(.project==$p and .machine==$m)' "$registry")
  [ -n "$installed" ] || fail 'Machine is not registered in this project.'
  [ "$(printf '%s' "$installed" | jq -r '.scope // "project"')" = global ] || project_instructions_prepare
  integration_check "$installed"
  if printf '%s' "$installed" | jq -e '.source.type=="development"' >/dev/null;then development=true;fi
  if [ -z "$channel" ] && { [ "$development" = true ] || [ "$(printf '%s' "$installed" | jq -r .channel)" = dev ]; };then
    channel=all;latest_machines
    # Local development is replaced by the preferred stable/RC even when its
    # version is lower than the source checkout's future machine version.
    row=$(jq '.[0] // empty' "$work_dir/latest.json")
    [ -z "$row" ] || channel=$(printf '%s' "$row"|jq -r .channel)
  elif [ -z "$channel" ] && [ "$(printf '%s' "$installed" | jq -r .channel)" = rc ];then
    channel=all;release_catalog
    # Prefer a stable successor, but keep following RC when stable would downgrade.
    row=$(jq --arg installed "$(printf '%s' "$installed" | jq -r .version)" '
      ($installed | split(".") | map(tonumber)) as $current |
      [.[] | select(.channel == "rc" or
        (.channel == "stable" and (.version | split(".") | map(tonumber)) >= $current))] |
      max_by([{stable:2,rc:1}[.channel], (.version | split(".") | map(tonumber))]) // empty
    ' "$work_dir/catalog.json")
    printf '%s' "$row" | jq -s '.' > "$work_dir/catalog.json" || fail 'Cannot stage selected RC successor.'
    [ -z "$row" ] || channel=$(printf '%s' "$row" | jq -r .channel)
  elif [ -z "$channel" ] && [ "$(printf '%s' "$installed"|jq -r '.scope // "project"')" = global ];then
    channel=all;latest_machines
    row=$(jq '.[0] // empty' "$work_dir/latest.json")
    [ -z "$row" ] || channel=$(printf '%s' "$row"|jq -r .channel)
  else
    [ -n "$channel" ] || channel=$(printf '%s' "$installed" | jq -r .channel)
    release_catalog
    row=$(jq '.[0] // empty' "$work_dir/catalog.json")
  fi
  [ -n "$row" ] || { [ "${repair_missing:-false}" != true ] || fail 'Cannot restore incomplete machine: no applicable published release.'; styles_sync
    project_instructions_sync
    styles_finish_standalone; action_printf warning 'No applicable release: %s (%s) in %s\n' "$machine" "$channel" "$project"; return 0; }
  if [ "$development" = false ] && ! jq -ne --arg a "$(printf '%s' "$row"|jq -r .version)" --arg b "$(printf '%s' "$installed"|jq -r .version)" \
    --arg old "$(printf '%s' "$installed"|jq -r '.tag|if endswith("-dev") then "dev" elif endswith("-rc") then "rc" else "stable" end')" --arg new "$channel" \
    '($a|split(".")|map(tonumber)) as $av | ($b|split(".")|map(tonumber)) as $bv |
      {dev:0,rc:1,stable:2} as $rank | ($av > $bv) or ($av == $bv and $rank[$new] > $rank[$old])' >/dev/null; then
    if [ "${repair_missing:-false}" = true ];then
      [ "$(printf '%s' "$row" | jq -r .tag)" = "$(printf '%s' "$installed" | jq -r .tag)" ] || fail 'Cannot restore incomplete machine without downgrading its registered release.'
    else
    jq --arg p "$project" --arg m "$machine" --arg c "$channel" \
      '(.installations[]|select(.project==$p and .machine==$m)).channel=$c' "$registry" > "$state/registry.new" || fail 'Cannot stage registry update.'
    mv "$state/registry.new" "$registry" || fail 'Cannot commit registry update.'
    styles_sync
  project_instructions_sync
  styles_finish_standalone
    refresh_integrations
    action_printf success 'Already current: %s in %s\n' "$machine" "$project"; return 0
    fi
  fi
  version=$(printf '%s' "$row"|jq -r .version)
  tag=$(printf '%s' "$row" | jq -r '.tag')
  cached="$state/releases/$tag";archive="$cached/double-$tag.tar.gz"
  if [ ! -d "$cached" ]; then download_release; fi
  no_symlinks "$archive"; no_symlinks "$cached/SHA256SUMS.txt"
  [ -f "$archive" ] && [ -f "$cached/SHA256SUMS.txt" ] || fail 'Incomplete cache entry.'
  local expected actual
  expected=$(awk -v name="double-$tag.tar.gz" '$2==name || $2=="*"name {print $1}' "$cached/SHA256SUMS.txt")
  [[ "$expected" =~ ^[a-fA-F0-9]{64}$ ]] || fail 'Invalid cached checksum.'
  if command -v sha256sum >/dev/null 2>&1; then actual=$(sha256sum "$archive" | awk '{print $1}'); else actual=$(shasum -a 256 "$archive" | awk '{print $1}'); fi
  [ "$(printf '%s' "$expected" | tr A-F a-f)" = "$actual" ] || fail 'Cached package checksum mismatch.'
  validate_archive "$archive"
  awk '!/\/$/ && $0!=".double" && $0!="./.double" {sub(/^\.\//, ""); print}' "$work_dir/members" > "$work_dir/files"
  [ "$(sort "$work_dir/files" | uniq -d | wc -l | tr -d ' ')" = 0 ] || fail 'Duplicate archive file paths.'

  cp "$work_dir/files" "$work_dir/new-files"
  inventory_check
  printf '%s' "$installed" | jq -r '.files[]' > "$work_dir/files"
  inventory_check
  # A new release must not claim existing files outside the previous inventory.
  while IFS= read -r file; do
    if [ -e "$project/$file" ]; then
      jq -e --arg f "$file" '.files|index($f)!=null' <<< "$installed" >/dev/null || fail "Unowned destination exists: $file"
      [ -f "$project/$file" ] || fail 'Managed destination is not a regular file.'
    fi
  done < "$work_dir/new-files"
  no_symlinks "$state/backups"
  mkdir -p "$state/backups"
  backup=$(mktemp -d "$state/backups/backup.XXXXXX")
  printf '%s\n' "$installed" > "$backup/installation.json"
  cat "$work_dir/files" "$work_dir/new-files" > "$work_dir/all-files"
  machine_roots "$work_dir/all-files" > "$work_dir/roots"
  snapshot_directories "$project" "$work_dir/roots" "$backup"
  printf 'complete\n' > "$backup/complete"
  mkdir "$work_dir/unpacked"
  tar -xzf "$archive" -C "$work_dir/unpacked" || fail 'Cannot extract validated package.'
  transaction=$(mktemp -d "$state/transactions/update.XXXXXX")
  cp "$work_dir/files" "$transaction/files"
  cp "$work_dir/new-files" "$transaction/new-files"
  cp -Rp "$backup/old" "$transaction/old" || fail 'Cannot preserve update recovery directories.'
  cp "$backup/roots" "$transaction/roots" || fail 'Cannot preserve update roots.'
  cp "$backup/snapshot-complete" "$transaction/snapshot-complete" || fail 'Cannot preserve snapshot marker.'
  cp -p "$registry" "$transaction/registry-before.json" || fail 'Cannot preserve installation registry.'
  printf '%s\n' "$installed" > "$transaction/installation.json"
  transaction_kind=update;transaction_project="$project"
  while IFS= read -r file; do rm -f -- "$project/$file" || fail 'Cannot remove previous file.'; done < "$work_dir/files"
  : > "$transaction/directories"
  while IFS= read -r file; do
    dir=$(dirname "$file")
    while [ "$dir" != . ] && [ ! -d "$project/$dir" ]; do
      printf '%s\n' "$dir" >> "$transaction/directories"; dir=$(dirname "$dir")
    done
    mkdir -p "$project/$(dirname "$file")"
    cp -p -- "$work_dir/unpacked/$file" "$project/$file" || fail 'Update write failed; rolling back.'
  done < "$work_dir/new-files"
  jq -Rn '[inputs]' < "$work_dir/new-files" > "$work_dir/files.json"
  jq -Rn '[inputs]' < "$transaction/directories" > "$work_dir/dirs.json"
  jq --arg p "$project" --arg m "$machine" --arg t "$tag" --arg v "$version" --arg c "$channel" \
    --slurpfile f "$work_dir/files.json" --slurpfile d "$work_dir/dirs.json" \
    '(.installations[]|select(.project==$p and .machine==$m)) |= (del(.source)|.version=$v|.tag=$t|.channel=$c|.files=$f[0]|.directories=((.directories+$d[0])|unique))' \
    "$registry" > "$state/registry.new" || fail 'Cannot stage registry update.'
  mv "$state/registry.new" "$registry" || fail 'Cannot commit registry update.'
  styles_sync
  project_instructions_sync
  styles_finish_standalone
  transaction_done="$transaction";transaction='';rm -rf -- "$transaction_done"
  refresh_integrations
  action_printf success 'Updated %s in %s to %s; backup: %s\n' "$machine" "$project" "$version" "$backup"
  offer_backup_cleanup "$backup"
}

select_backups() {
  local entry p m key i count=0
  local -a keys newest
  no_symlinks "$state/backups"
  for entry in "$state"/backups/backup.*; do
    [ -e "$entry" ] || continue
    no_symlinks "$entry";no_symlinks "$entry/installation.json"
    p=$(jq -er '.project|select(type=="string")' "$entry/installation.json") || fail 'Invalid backup metadata.'
    m=$(jq -er '.machine|select(type=="string")' "$entry/installation.json") || fail 'Invalid backup metadata.'
    [ -z "$project" ] || [ "$p" = "$project" ] || continue
    [ -z "$machine" ] || [ "$m" = "$machine" ] || continue
    if [ "$keep_latest" = true ];then
      key="$m:$p"
      for ((i=0;i<count;i++));do
        if [ "${keys[i]}" = "$key" ];then break;fi
      done
      if [ "$i" -eq "$count" ];then
        keys[i]="$key";newest[i]="$entry";count=$((count+1));continue
      fi
      if [[ "$entry/installation.json" -nt "${newest[i]}/installation.json" ]];then
        local previous="${newest[i]}"
        newest[i]="$entry";entry="$previous"
      fi
    fi
    printf 'Delete backup: %s (%s / %s)\n' "$entry" "$p" "$m"
    printf '%s\0' "$entry" >> "$work_dir/selected"
  done
}

select_cache() {
  local entry tag m version channel file
  no_symlinks "$state/releases"
  : > "$work_dir/cache.jsonl"
  for entry in "$state/releases/"*;do
    [ -d "$entry" ] || continue
    tag=${entry##*/}
    [[ "$tag" =~ ^(machine-[a-z0-9-]+|double-agent)-([0-9]+\.[0-9]+\.[0-9]+)(-(rc|dev))?$ ]] || continue
    m=${BASH_REMATCH[1]};version=${BASH_REMATCH[2]};channel=${BASH_REMATCH[4]:-stable}
    [ -z "$machine" ] || [ "$m" = "$machine" ] || continue
    no_symlinks "$entry"
    if [ ! -e "$entry/release.json" ] && [ ! -L "$entry/release.json" ];then continue;fi
    for file in release.json SHA256SUMS.txt "double-$tag.tar.gz";do
      [ -f "$entry/$file" ] && [ ! -L "$entry/$file" ] || fail "Incomplete or unsafe cache: $entry"
    done
    jq -e --arg tag "$tag" '.tag==$tag' "$entry/release.json" >/dev/null || fail "Invalid cache metadata: $entry"
    jq -cn --arg tag "$tag" --arg m "$m" --arg v "$version" --arg c "$channel" \
      '[$m,$c,($v|split(".")|map(tonumber)),$tag]' >> "$work_dir/cache.jsonl"
  done
  jq -sr --argjson keep "$keep_latest" '
    group_by(.[0:2])[] | sort_by(.[2]) | if $keep then .[:-1] else . end | .[][3]
  ' "$work_dir/cache.jsonl" > "$work_dir/tags"
  while IFS= read -r tag;do
    entry="$state/releases/$tag"
    printf 'Delete cache: %s\n' "$entry"
    printf '%s\0' "$entry" >> "$work_dir/selected"
  done < "$work_dir/tags"
}

clean_selected() {
  local entry tag size total=0
  state_init;mutation_begin
  : > "$work_dir/selected"
  [ "$scope" = cache ] || select_backups
  [ "$scope" = backups ] || select_cache
  [ -s "$work_dir/selected" ] || { printf 'No matching entries.\n';return 0; }
  while IFS= read -r -d '' entry;do
    if [ "${entry%/*}" = "$state/releases" ];then
      tag=${entry##*/}
      size=$(du -k "$entry/release.json" "$entry/SHA256SUMS.txt" "$entry/double-$tag.tar.gz" | awk '{s+=$1} END {print s}')
    else
      size=$(du -sk "$entry" | awk 'NR==1 {print $1}')
    fi
    total=$((total+size))
  done < "$work_dir/selected"
  printf 'Estimated disk usage: %s KiB\n' "$total"
  confirm_action
  while IFS= read -r -d '' entry;do
    no_symlinks "$entry"
    if [ "${entry%/*}" = "$state/releases" ];then
      tag=${entry##*/}
      rm -f -- "$entry/release.json" "$entry/SHA256SUMS.txt" "$entry/double-$tag.tar.gz"
      rmdir "$entry" 2>/dev/null || printf 'Retained directory with other files: %s\n' "$entry"
    else
      rm -rf -- "$entry" || fail 'Backup cleanup failed.'
    fi
  done < "$work_dir/selected"
}


cron_marker() {
  local digest
  if command -v sha256sum >/dev/null 2>&1; then digest=$(printf '%s' "$state" | sha256sum); else digest=$(printf '%s' "$state" | shasum -a 256); fi
  marker="# double-installer:${digest%% *}"
}

cron_read() {
  # crontab uses exit 1 for an empty table, but also for operational errors.
  if LC_ALL=C crontab -l > "$work_dir/crontab.old" 2> "$work_dir/crontab.error"; then return 0; fi
  if LC_ALL=C awk 'tolower($0) ~ /no crontab for/ {found=1} END {exit !found}' "$work_dir/crontab.error"; then
    : > "$work_dir/crontab.old"
  else
    fail 'Cannot read crontab; existing entries were not changed.'
  fi
}

cron_without_owned() {
  awk -v marker="$marker" 'length($0)<length(marker) || substr($0,length($0)-length(marker)+1)!=marker' \
    "$work_dir/crontab.old" > "$work_dir/crontab.new"
}

shell_quote() {
  local value="$1" prefix
  printf "'"
  while [[ "$value" == *"'"* ]]; do
    prefix="${value%%\'*}"
    printf '%s' "$prefix" "'\"'\"'"
    value="${value#*\'}"
  done
  printf "%s'" "$value"
}

cron_remove_owned() {
  cron_marker
  if ! command -v crontab >/dev/null 2>&1; then
    [ ! -f "$state/scheduling.json" ] || fail 'Owned cron metadata exists, but crontab is unavailable; cannot confirm removal.'
    printf 'Cron unavailable; interactive updates remain available.\n';return 0
  fi
  cron_read;cron_without_owned
  if ! cmp -s "$work_dir/crontab.old" "$work_dir/crontab.new"; then
    crontab "$work_dir/crontab.new" || fail 'Cannot remove owned cron task.'
  fi
  rm -f -- "$state/scheduling.json"
  printf 'Owned cron tasks removed.\n'
}

cron_create() {
  local schedule="$1" bash_path script_path command_line field count=0 log_path
  command -v crontab >/dev/null 2>&1 || fail 'Cron unavailable; use interactive updates.'
  case "$schedule" in *$'\n'*|*$'\r'*|*%*) usage_error 'Invalid cron schedule.' ;; esac
  # Accept a portable numeric five-field schedule; crontab validates ranges.
  set -f
  for field in $schedule; do
    [[ "$field" =~ ^[0-9*/,-]+$ ]] || usage_error 'Use a numeric five-field cron schedule.'
    count=$((count+1))
  done
  set +f
  [ "$count" -eq 5 ] || usage_error 'Cron schedule requires five fields.'
  state_init;mutation_begin;cron_marker
  bash_path=$(command -v bash)
  script_path="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)/$(basename "${BASH_SOURCE[0]}")"
  for field in "$bash_path" "$script_path" "$PATH" "$HOME" "$state_root"; do
    case "$field" in *$'\n'*|*$'\r'*) fail 'Cron paths/environment must not contain newlines.' ;; esac
  done
  # Quote for cron's POSIX shell; percent has special meaning even in quotes.
  command_line="$(shell_quote "$bash_path") $(shell_quote "$script_path") update-all --non-interactive"
  command_line="PATH=$(shell_quote "$PATH") HOME=$(shell_quote "$HOME") DOUBLE_STATE_DIR=$(shell_quote "$state_root") $command_line"
  log_path="$state/cron.log"
  command_line="$command_line >> $(shell_quote "$log_path") 2>&1"
  command_line="${command_line//%/\\%}"
  cron_read;cron_without_owned
  printf '%s %s %s\n' "$schedule" "$command_line" "$marker" >> "$work_dir/crontab.new"
  no_symlinks "$state/scheduling.json";no_symlinks "$log_path"
  # Store intent first so a failed/interrupted cron write remains discoverable.
  jq -n --arg s "$schedule" --arg m "$marker" --arg script "$script_path" \
    '{schedule:$s,marker:$m,script:$script}' > "$state/scheduling.json"
  crontab "$work_dir/crontab.new" || fail 'Cron creation failed; retained scheduling metadata for cleanup.'
  printf 'Scheduled automatic updates: %s\n' "$schedule"
}

uninstall_everything() {
  local row
  state_init;registry_check
  printf 'Full uninstall: all registered machines and installer state in %s\n' "$state"
  if [ -f "$registry" ]; then jq -r '.installations[]|"  \(.project) / \(.machine)"' "$registry";fi
  confirm_action
  mutation_begin
  cron_remove_owned
  jq -c '.installations[]' "$registry" > "$work_dir/uninstall-installations"
  # Keep the shared lock through project removals and final state cleanup.
  yes=true
  while IFS= read -r row; do
    project=$(printf '%s' "$row" | jq -r .project)
    machine=$(printf '%s' "$row" | jq -r .machine)
    remove_machine
  done < "$work_dir/uninstall-installations"
  [ "$(jq '.installations|length' "$registry")" -eq 0 ] || fail 'Uninstall incomplete; registry retained.'
  # Delete installer-owned state only. Other components share the parent root.
  # Keep lock in place until files are gone, then remove owned directories.
  local entry
  for entry in "$state"/* "$state"/.[!.]* "$state"/..?*; do
    [ -e "$entry" ] || [ -L "$entry" ] || continue
    [ "$entry" != "$mutation_lock" ] || continue
    rm -rf -- "$entry" || fail 'State cleanup incomplete.'
  done
  rmdir "$mutation_lock";mutation_lock=''
  rmdir "$state" || fail 'Installer state directory is not empty.'
  rmdir "$state_root" 2>/dev/null || true
  printf 'Full uninstall complete.\n'
}

# Internal all-channel discovery; explicit --all/global operations own fallback.
latest_machines() {
  release_catalog
  jq '
    [.[] | . as $r | select(([.assets[]|select(.name == ("double-"+$r.tag+".tar.gz"))]|length)==1)
      | select(([.assets[]|select(.name=="SHA256SUMS.txt")]|length)==1)]
    | group_by(.machine) | map(max_by([{stable:2,rc:1}[.channel], (.version|split(".")|map(tonumber))]))
    | sort_by(.machine)
  ' "$work_dir/catalog.json" > "$work_dir/latest.json" || fail 'Cannot select latest machine releases.'
}

verify_cached() {
  local cached="$1" tag="$2" expected actual archive
  archive="$cached/double-$tag.tar.gz"
  no_symlinks "$archive"; no_symlinks "$cached/SHA256SUMS.txt"; no_symlinks "$cached/release.json"
  [ -f "$archive" ] && [ -f "$cached/SHA256SUMS.txt" ] && [ -f "$cached/release.json" ] || fail 'Incomplete cached release.'
  jq -e --arg tag "$tag" '.tag==$tag' "$cached/release.json" >/dev/null || fail 'Cached metadata mismatch.'
  expected=$(awk -v name="double-$tag.tar.gz" '$2==name || $2=="*"name {print $1}' "$cached/SHA256SUMS.txt")
  [[ "$expected" =~ ^[a-fA-F0-9]{64}$ ]] || fail 'Invalid cached checksum.'
  if command -v sha256sum >/dev/null; then actual=$(sha256sum "$archive"|awk '{print $1}');else actual=$(shasum -a 256 "$archive"|awk '{print $1}');fi
  [ "$(printf '%s' "$expected"|tr A-F a-f)" = "$actual" ] || fail 'Cached checksum mismatch.'
  validate_archive "$archive"
}

download_all() {
  local row tag result=0 script_path
  channel=all;machine='';version='';latest_machines
  [ "$(jq 'length' "$work_dir/latest.json")" -gt 0 ] || fail 'No published machine packages available.'
  jq -c '.[]' "$work_dir/latest.json" > "$work_dir/bulk"
  script_path="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)/$(basename "${BASH_SOURCE[0]}")"
  state_init
  while IFS= read -r row; do
    machine=$(printf '%s' "$row"|jq -r .machine); tag=$(printf '%s' "$row"|jq -r .tag)
    if [ -d "$state/releases/$tag" ]; then
      if (verify_cached "$state/releases/$tag" "$tag");then printf 'Verified cached: %s\n' "$tag";else result=1;fi
    elif ! bash "$script_path" download --machine "$machine" --version "$(printf '%s' "$row"|jq -r .version)" --channel "$(printf '%s' "$row"|jq -r .channel)"; then result=1; fi
  done < "$work_dir/bulk"
  return "$result"
}

select_agents() {
  local agent_scan_mode=found detected_agents=('') detected answer='' claude_detected=false antigravity_detected=false shared_path claude_path antigravity_path scope_label
  local doctor_heading='' doctor_ok='' doctor_warning='' doctor_reset=''
  selected_agents=()
  if [ "${integration_scope:-project}" = global ];then
    scope_label='Global';shared_path="$HOME/.agents/skills";claude_path="${CLAUDE_CONFIG_DIR:-$HOME/.claude}/skills";antigravity_path="$HOME/.gemini/config/skills"
  else
    scope_label="Project ($project)";shared_path="$project/.agents/skills";claude_path="$project/.claude/skills"
  fi
  action_printf info 'Integration scope: %s\n' "$scope_label"
  if [ -n "$agent" ];then
    selected_agents+=("$agent")
    case "$agent" in claude) detected="$claude_path" ;; antigravity) detected="$antigravity_path" ;; *) detected="$shared_path" ;; esac
    action_printf info 'Selected %s integration: %s\n' "$agent" "$detected"
    return
  fi
  selected_agents+=(shared)
  action_printf info 'Shared integration will be installed at: %s\n' "$shared_path"
  if [ -t 1 ] && [ "${TERM:-}" != dumb ] && [ -z "${NO_COLOR+x}" ];then
    doctor_heading=$'\033[1;36m';doctor_ok=$'\033[32m';doctor_warning=$'\033[33m';doctor_reset=$'\033[0m'
  fi
  doctor_agents
  if [ "${#detected_agents[@]}" -le 1 ];then
    action_printf warning 'No agents detected; installing shared .agents/skills only.\n';return
  fi
  action_printf warning 'Detection is based on local evidence; it does not verify agent login or skill loading.\n'
  for detected in "${detected_agents[@]}";do
    [ "$detected" != claude ] || claude_detected=true
    if [ "$detected" = antigravity ] && [ "${integration_scope:-project}" = global ];then antigravity_detected=true;fi
  done
  if [ "$claude_detected" = false ] && [ "$antigravity_detected" = false ];then
    action_printf info 'No detected agent requires an additional dedicated integration.\n';return
  fi
  if [ "${non_interactive:-false}" = true ] || [ "${yes:-false}" = true ] || [ ! -t 0 ];then
    action_printf warning 'Non-interactive input; dedicated integrations will not be added. Use --agent to select one explicitly.\n';return
  fi
  if [ "$claude_detected" = true ];then action_printf info 'Additional Claude Code integration: %s\n' "$claude_path";fi
  if [ "$antigravity_detected" = true ];then action_printf info 'Additional Antigravity integration: %s\n' "$antigravity_path";fi
  action_printf info 'Add the additional integrations listed above? [y/N] '
  if ! IFS= read -r answer;then answer='';fi
  case "$answer" in
    y|Y|yes|YES)
      for detected in "${detected_agents[@]}";do
        case "$detected" in
          claude) selected_agents+=(claude) ;;
          antigravity) if [ "$antigravity_detected" = true ];then selected_agents+=(antigravity);fi ;;
          # These agents discover the common Agent Skills root; one copy is enough.
          ''|codex|cursor|copilot|gemini|opencode|cascade|pi) ;;
        esac
      done
      action_printf info 'Selected: shared and listed additional integrations.\n'
      ;;
    *) action_printf info 'Selected: shared integration only.\n' ;;
  esac
}

integrate_selected_agents() {
  local a result=0
  # Payload commits independently; every agent owns its own lock and rollback.
  if [ -n "$mutation_lock" ];then rmdir "$mutation_lock";mutation_lock='';fi
  # Bash 3.2 with nounset treats an empty array as unset (first dev install).
  for a in ${add_agents[@]+"${add_agents[@]}"};do
    if (
      work_dir=$(mktemp -d "${TMPDIR:-/tmp}/double-installer.XXXXXX")
      transaction='';mutation_lock='';trap cleanup EXIT
      attach_agent "$a"
    );then
      action_printf success 'Agent registration OK: %s / %s\n' "$machine" "$a"
    else
      action_printf error 'Agent registration FAILED: %s / %s; other registrations retained.\n' "$machine" "$a" >&2
      result=1
    fi
  done
  return "$result"
}

refresh_integrations() {
  local registered a add_agents=()
  registered=$(jq --arg p "$project" --arg m "$machine" '.installations[]|select(.project==$p and .machine==$m)' "$registry")
  printf '%s' "$registered"|jq -r '.integrations[]?.agent' > "$work_dir/refresh-agents"
  while IFS= read -r a;do
    [ -z "${agent:-}" ] || [ "$agent" = "$a" ] || continue
    add_agents+=("$a")
  done < "$work_dir/refresh-agents"
  integrate_selected_agents
}

agent_root() {
  case "$1" in
    shared|codex) if [ "${integration_scope:-global}" = project ];then agent_dir="$project/.agents";else agent_dir="$HOME/.agents";fi ;;
    claude) if [ "${integration_scope:-global}" = project ];then agent_dir="$project/.claude";else agent_dir="${CLAUDE_CONFIG_DIR:-$HOME/.claude}";fi ;;
    antigravity) [ "${integration_scope:-global}" = global ] || usage_error 'Antigravity has a dedicated integration only for global scope.';agent_dir="$HOME/.gemini/config" ;;
    *) usage_error 'Supported agents: codex, claude.' ;;
  esac
  agent_dir="${agent_dir%/}"
  case "$agent_dir" in /*) ;; *) usage_error 'Agent directory must be absolute (use a Git Bash path on Windows).' ;; esac
  case "$agent_dir" in *$'\n'*|*$'\r'*|*$'\t'*|*'<'*|*'>'*) usage_error 'Unsupported agent path characters.' ;; esac
  [ "$agent_dir" != / ] || usage_error 'Agent directory cannot be filesystem root.'
  [ "$1" = antigravity ] || [ -d "$(dirname "$agent_dir")" ] || usage_error 'Agent directory parent must already exist.'
  no_symlinks "$agent_dir/skills/$machine/SKILL.md"
}

integration_check() {
  # Existing external inventory has strict generated names and directory scopes.
  printf '%s' "$1" | jq -e '
    . as $r | (.integrations // []) as $i | ($i|type)=="array" and
    all($i[]; (.agent=="shared" or .agent=="codex" or .agent=="claude" or .agent=="antigravity") and
      (.root|type)=="string" and (.root|startswith("/")) and .root!="/" and
      (if .agent=="antigravity" then ($r.scope=="global" and (.root|endswith("/config"))) else true end) and
      (.root|explode|all(.>=32)) and .file==("skills/"+$r.machine+"/SKILL.md") and
      (.directories|type)=="array" and all(.directories[]; type=="string")) and
    ([$i[].agent]|length)==([$i[].agent]|unique|length)
  ' >/dev/null || fail 'Invalid agent integration inventory.'
  local line target
  printf '%s' "$1"|jq -c '.integrations[]?' > "$work_dir/check-integrations"
  while IFS= read -r line; do
    target=$(printf '%s' "$line"|jq -r '.root+"/"+.file');no_symlinks "$target"
    printf '%s' "$line" | jq -e '. as $i | all(.directories[]; .==$i.root or .==($i.root+"/skills") or .==($i.root+"/skills/"+($i.file|split("/")[1])) or ($i.agent=="antigravity" and ($i.root|endswith("/config")) and .==($i.root|rtrimstr("/config"))))' >/dev/null || fail 'Invalid agent directory inventory.'
  done < "$work_dir/check-integrations"
}

external_snapshot() {
  local target n
  target=$(dirname "$1")
  mkdir -p "$transaction/external"
  [ -f "$transaction/external-paths" ] || : > "$transaction/external-paths"
  n=$(wc -l < "$transaction/external-paths"|tr -d ' ')
  if [ -e "$target" ]; then
    [ -d "$target" ] || fail 'Agent skill root is not a directory.'
    [ -z "$(find "$target" ! -type d ! -type f -print)" ] || fail 'Agent directory contains unsupported entries.'
    cp -Rp -- "$target" "$transaction/external/$n" || fail 'Cannot preserve agent directory.'
  fi
  printf '%s\n' "$target" >> "$transaction/external-paths"
}

detach_registered_agents() {
  local row="$1" item result=0
  printf '%s' "$row"|jq -c '.integrations[]?' > "$work_dir/detach-agents"
  if [ -n "$mutation_lock" ];then rmdir "$mutation_lock";mutation_lock='';fi
  while IFS= read -r item;do
    if (
      work_dir=$(mktemp -d "${TMPDIR:-/tmp}/double-installer.XXXXXX")
      transaction='';mutation_lock='';trap cleanup EXIT
      state_init;mutation_begin
      integration_check "$row"
      transaction=$(mktemp -d "$state/transactions/detach.XXXXXX");transaction_kind=integration
      transaction_project="$project";: > "$transaction/directories"
      target=$(printf '%s' "$item"|jq -r '.root+"/"+.file')
      external_snapshot "$target"
      if ! jq -e --arg p "$project" --arg m "$machine" --arg a "$(printf '%s' "$item"|jq -r .agent)" --arg target "$target" \
        'any(.installations[]|select(.project==$p and .machine==$m)|.integrations[]?; .agent!=$a and (.root+"/"+.file)==$target)' "$registry" >/dev/null;then
        rm -f -- "$target" || fail 'Cannot remove agent entry point.'
      fi
      jq --arg p "$project" --arg m "$machine" --arg a "$(printf '%s' "$item"|jq -r .agent)" \
        '(.installations[]|select(.project==$p and .machine==$m)).integrations |= map(select(.agent!=$a))' "$registry" > "$state/registry.new" || fail 'Cannot stage registry update.'
      mv "$state/registry.new" "$registry" || fail 'Cannot commit registry update.'
      done_transaction="$transaction";transaction='';rm -rf -- "$done_transaction"
      prune_integrations "$(printf '%s' "$row"|jq --arg a "$(printf '%s' "$item"|jq -r .agent)" '.integrations |= map(select(.agent==$a))')"
    );then
      printf 'Agent removal OK: %s / %s\n' "$machine" "$(printf '%s' "$item"|jq -r .agent)"
    else
      printf 'Agent removal FAILED: %s / %s; successful removals retained.\n' "$machine" "$(printf '%s' "$item"|jq -r .agent)" >&2
      result=1
    fi
  done < "$work_dir/detach-agents"
  return "$result"
}

remove_integrations() {
  local row="$1" line target
  integration_check "$row"
  printf '%s' "$row" | jq -c '.integrations[]?' > "$work_dir/remove-integrations"
  while IFS= read -r line; do
    target=$(printf '%s' "$line"|jq -r '.root+"/"+.file')
    external_snapshot "$target"
    if ! jq -e --arg p "$project" --arg m "$machine" --arg a "$(printf '%s' "$line"|jq -r .agent)" --arg target "$target" \
      'any(.installations[]|select(.project==$p and .machine==$m)|.integrations[]?; .agent!=$a and (.root+"/"+.file)==$target)' "$registry" >/dev/null;then
      rm -f -- "$target" || fail 'Cannot remove agent entry point.'
    fi
  done < "$work_dir/remove-integrations"
}

prune_integrations() {
  local row="$1" dir
  printf '%s' "$row"|jq -r '.integrations[]?.directories[]'|LC_ALL=C sort -ru > "$work_dir/prune-integrations"
  while IFS= read -r dir; do no_symlinks "$dir";rmdir "$dir" 2>/dev/null || true;done < "$work_dir/prune-integrations"
}

attach_agent() {
  local agent="$1" row target existing backup dir dirs entry integration_scope
  state_init;mutation_begin
  row=$(jq --arg p "$project" --arg m "$machine" '.installations[]|select(.project==$p and .machine==$m)' "$registry")
  integration_check "$row"
  integration_scope=$(printf '%s' "$row"|jq -r '.scope // "project"')
  agent_root "$agent";target="$agent_dir/skills/$machine/SKILL.md"
  existing=$(printf '%s' "$row"|jq -r --arg a "$agent" '.integrations[]?|select(.agent==$a)|.root+"/"+.file')
  # Codex uses the shared root too; reuse owned files without claiming foreign ones.
  if [ -z "$existing" ];then
    existing=$(printf '%s' "$row"|jq -r --arg target "$target" '[.integrations[]?|select((.root+"/"+.file)==$target)][0]|if .==null then empty else .root+"/"+.file end')
  fi
  [ -z "$existing" ] || [ "$existing" = "$target" ] || fail 'Agent location changed; remove its previous integration first.'
  [ ! -e "$(dirname "$target")" ] || [ "$existing" = "$target" ] || fail "Unowned skill directory exists: $(dirname "$target")"
  entry="$project/.double/skills/$machine/SKILL.md"
  [ -f "$entry" ] || entry="$project/.double/workflows/$machine/$machine-workflow.md"
  [ -f "$entry" ] || fail "Machine has no published skill/workflow entry point: $machine"
  no_symlinks "$entry"
  cat > "$work_dir/agent-skill.md" <<EOF || fail 'Cannot prepare agent entry point.'
---
name: $machine
description: Use Double $machine workflows and templates when the user asks to work with this machine.
---

Read and follow the [canonical machine entry point](<$entry>).
If an update moves that entry, use the published skill at
<$project/.double/skills/$machine/SKILL.md> or workflow at
<$project/.double/workflows/$machine/$machine-workflow.md>.
Machine operating materials are rooted at <$project/.double/>.
Resolve .double/ operating references against that managed root, including
references to other installed machines. Keep user ideas/, goals/, knowledge/
and project files in the user's active project, never in the managed root.
This skill is an integration entry point, not a background agent or daemon.
EOF
  if [ -f "$target" ] && cmp -s "$work_dir/agent-skill.md" "$target" &&
    printf '%s' "$row"|jq -e --arg a "$agent" 'any(.integrations[]?;.agent==$a)' >/dev/null;then
    action_printf success 'Agent integration already current: %s / %s\n' "$machine" "$agent";return
  fi
  # Back up user edits before replacing a registered wrapper.
  if [ -f "$target" ] && ! cmp -s "$work_dir/agent-skill.md" "$target"; then
    no_symlinks "$state/backups";mkdir -p "$state/backups"
    backup=$(mktemp -d "$state/backups/backup.XXXXXX")
    printf '%s\n' "$row" > "$backup/installation.json"
    printf 'skills/%s\n' "$machine" > "$work_dir/agent-backup-roots"
    snapshot_directories "$agent_dir" "$work_dir/agent-backup-roots" "$backup"
    printf 'complete\n' > "$backup/complete"
    printf '%s\n' "$target" > "$backup/agent-path"
    action_printf warning 'Agent entry point backup: %s\n' "$backup"
  fi
  transaction=$(mktemp -d "$state/transactions/integrate.XXXXXX");transaction_kind=integration
  transaction_project="$project"
  external_snapshot "$target"
  : > "$transaction/directories"
  dir=$(dirname "$target")
  while [ ! -d "$dir" ]; do printf '%s\n' "$dir" >> "$transaction/directories";dir=$(dirname "$dir");done
  mkdir -p "$(dirname "$target")"
  cp -p -- "$work_dir/agent-skill.md" "$target" || fail 'Cannot write agent entry point.'
  # Carry ownership of shared created directories to the last remaining skill.
  jq -Rn '[inputs]' < "$transaction/directories" > "$work_dir/agent-dirs.json"
  jq --arg p "$project" --arg m "$machine" --arg a "$agent" --arg root "$agent_dir" --arg file "skills/$machine/SKILL.md" --arg scope "$integration_scope" --slurpfile d "$work_dir/agent-dirs.json" '
    . as $reg | ([$d[0][]] + [.installations[].integrations[]? | select(.root==$root) | .directories[] | select(.==$root or .==($root+"/skills") or .==($root+"/skills/"+$m) or ($a=="antigravity" and .==($root|rtrimstr("/config"))))])|unique as $dirs |
    $reg | (.installations[]|select(.project==$p and .machine==$m)) |=
      (.scope=$scope | .integrations=((.integrations // [] | map(select(.agent!=$a))) + [{agent:$a,root:$root,file:$file,directories:$dirs}]))
  ' "$registry" > "$state/registry.new" || fail 'Cannot stage registry update.'
  mv "$state/registry.new" "$registry" || fail 'Cannot commit registry update.'
  local done_transaction="$transaction";transaction='';rm -rf -- "$done_transaction"
  action_printf success 'Integrated %s with %s: %s\n' "$machine" "$agent" "$target"
  offer_backup_cleanup "${backup:-}"
}

global_add() {
  local wanted_machine="$machine" policy="$channel" row a result=0 integration_scope=global
  local selected_agents=() add_agents=()
  state_init;select_agents
  add_agents=("${selected_agents[@]}")
  channel="${policy:-all}";machine="$wanted_machine";latest_machines
  [ "$(jq 'length' "$work_dir/latest.json")" -gt 0 ] || fail 'No published machine packages available.'
  jq -c '.[]' "$work_dir/latest.json" > "$work_dir/global-machines"
  no_symlinks "$state/global";mkdir -p "$state/global";project=$(cd "$state/global" && pwd -P)
  while IFS= read -r row;do
    machine=$(printf '%s' "$row"|jq -r .machine)
    registry_check
    if [ -f "$registry" ] && jq -e --arg p "$project" --arg m "$machine" '.installations[]|select(.project==$p and .machine==$m)' "$registry" >/dev/null;then
      if ! integrate_selected_agents;then result=1;fi
    else
      if ! (
        work_dir=$(mktemp -d "${TMPDIR:-/tmp}/double-installer.XXXXXX")
        trap cleanup EXIT
        channel=$(printf '%s' "$row"|jq -r .channel);version=$(printf '%s' "$row"|jq -r .version)
        add_machine
      );then result=1;fi
    fi
  done < "$work_dir/global-machines"
  return "$result"
}

project_add_all() {
  local policy="$channel" row result=0 count=0
  channel="${policy:-all}";machine='';latest_machines
  [ "$(jq 'length' "$work_dir/latest.json")" -gt 0 ] || fail 'No published machine packages available.'
  jq -c '.[]' "$work_dir/latest.json" > "$work_dir/project-machines"
  while IFS= read -r row <&3;do
    count=$((count+1))
    if ! (
      work_dir=$(mktemp -d "${TMPDIR:-/tmp}/double-installer.XXXXXX")
      mutation_lock='';transaction='';trap cleanup EXIT
      machine=$(printf '%s' "$row"|jq -r .machine)
      channel=$(printf '%s' "$row"|jq -r .channel);version=$(printf '%s' "$row"|jq -r .version)
      add_machine
    );then result=1;action_printf error 'Machine installation failed; continuing with the remaining machines.\n' >&2;fi
  done 3< "$work_dir/project-machines"
  action_printf info 'Processed %s available machines in %s.\n' "$count" "$project"
  return "$result"
}

project_update_all() {
  local row machine_name result=0 count=0 script_path
  project_init;state_init;registry_check
  export DOUBLE_INSTALLER_RELEASE_CATALOG="$work_dir/shared-releases.json"
  if [ -f "$registry" ];then
    jq -c --arg p "$project" '.installations[]|select(.project==$p and (.scope // "project")=="project")' "$registry" > "$work_dir/project-updates"
  else : > "$work_dir/project-updates";fi
  script_path="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)/$(basename "${BASH_SOURCE[0]}")"
  while IFS= read -r row <&3;do
    local args=(update --project "$project" --machine "$(printf '%s' "$row"|jq -r .machine)")
    [ -z "$channel" ] || args+=(--channel "$channel")
    [ "$non_interactive" = false ] || args+=(--non-interactive)
    [ "${backup_policy:-ask}" = ask ] || args+=(--backup-policy "$backup_policy")
    count=$((count+1))
    if ! DOUBLE_INSTALLER_NESTED_UPDATE=1 bash "$script_path" "${args[@]}";then
      result=1;action_printf error 'Update failed; continuing with other project machines.\n' >&2
    fi
  done 3< "$work_dir/project-updates"
  action_printf info 'Checked %s registered machines in %s.\n' "$count" "$project"
  if ! (channel=all;machine='';version='';latest_machines);then
    action_printf warning 'Could not discover additional available machines.\n' >&2
    return 1
  fi
  if [ -f "$registry" ];then
    jq -r --arg p "$project" --slurpfile registry "$registry" '
      .[] | . as $available | select(any($registry[0].installations[]; .project==$p and .machine==$available.machine) | not)
      | "  - " + .machine + " " + .version + " (" + .channel + ")"' "$work_dir/latest.json" > "$work_dir/project-available"
  else
    jq -r '.[] | "  - " + .machine + " " + .version + " (" + .channel + ")"' "$work_dir/latest.json" > "$work_dir/project-available"
  fi
  if [ -s "$work_dir/project-available" ];then
    action_printf info 'Additional machines available to add:\n'
    cat "$work_dir/project-available"
    action_printf info 'Run add --project [DIR] --machine ID, or add --project [DIR] --all.\n'
  else
    action_printf info 'No additional published machines available to add.\n'
  fi
  return "$result"
}

global_update() {
  local row result=0 script_path
  state_init;registry_check
  [ -f "$registry" ] || fail 'No global installations; use add --global first.'
  jq -c --arg m "$machine" --arg a "$agent" '.installations[]|select(.scope=="global")|select($m=="" or .machine==$m)|select($a=="" or any(.integrations[]?;.agent==$a))' "$registry" > "$work_dir/global-updates"
  [ -s "$work_dir/global-updates" ] || fail 'No matching global installations; use add --global first.'
  script_path="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)/$(basename "${BASH_SOURCE[0]}")"
  while IFS= read -r row;do
    local args=(update --project "$(printf '%s' "$row"|jq -r .project)" --machine "$(printf '%s' "$row"|jq -r .machine)")
    [ -z "$channel" ] || args+=(--channel "$channel")
    [ "$non_interactive" = false ] || args+=(--non-interactive)
    [ "${backup_policy:-ask}" = ask ] || args+=(--backup-policy "$backup_policy")
    if ! bash "$script_path" "${args[@]}";then result=1;fi
  done < "$work_dir/global-updates"
  return "$result"
}

global_remove() {
  local row remaining target filtered
  state_init;project="$state/global";project_init;mutation_begin
  row=$(jq --arg p "$project" --arg m "$machine" '.installations[]|select(.project==$p and .machine==$m)' "$registry")
  [ -n "$row" ] || fail 'Global machine is not registered.'
  integration_check "$row"
  if [ -n "$agent" ];then
    filtered=$(printf '%s' "$row"|jq --arg a "$agent" '.integrations |= map(select(.agent==$a))')
    [ "$(printf '%s' "$filtered"|jq '.integrations|length')" -gt 0 ] || fail 'Agent integration is not registered.'
    remaining=$(printf '%s' "$row"|jq --arg a "$agent" '[.integrations[]|select(.agent!=$a)]|length')
    if [ "$remaining" -gt 0 ];then
      confirm_action
      transaction=$(mktemp -d "$state/transactions/detach.XXXXXX");transaction_kind=integration;transaction_project="$project"
      : > "$transaction/directories"
      remove_integrations "$filtered"
      jq --arg p "$project" --arg m "$machine" --arg a "$agent" '(.installations[]|select(.project==$p and .machine==$m)).integrations |= map(select(.agent!=$a))' "$registry" > "$state/registry.new" || fail 'Cannot stage registry update.'
      mv "$state/registry.new" "$registry" || fail 'Cannot commit registry update.'
      local done_transaction="$transaction";transaction='';rm -rf -- "$done_transaction"
      prune_integrations "$filtered";printf 'Removed %s integration for %s\n' "$machine" "$agent";return
    fi
  fi
  remove_machine
}

# Common automation options are accepted by every command, including read-only
# commands. Keep explicit consent separate from the promise never to read stdin.
non_interactive=false
backup_policy=ask
backup_policy_explicit=false
filtered_args=()
while [ "$#" -gt 0 ];do
  case "$1" in
    --non-interactive) non_interactive=true;shift ;;
    --backup-policy)
      [ "$#" -ge 2 ] || usage_error 'Missing value for --backup-policy'
      case "$2" in keep|delete|ask) ;; *) usage_error 'Backup policy must be keep, delete or ask.' ;; esac
      backup_policy="$2";backup_policy_explicit=true;shift 2 ;;
    *) filtered_args+=("$1");shift ;;
  esac
done
set -- ${filtered_args[@]+"${filtered_args[@]}"}
if [ "$backup_policy_explicit" = true ];then
  case "${1:-help}" in add|dev|update|update-all) ;;
    *) usage_error '--backup-policy requires add, dev, update or update-all.' ;;
  esac
  [ "$non_interactive" = false ] || [ "$backup_policy" != ask ] || usage_error '--backup-policy ask conflicts with --non-interactive.'
fi
command_name="${1:-help}"
if [ "$command_name" = --version ];then
  [ "$#" -eq 1 ] || { printf 'Error: --version accepts no arguments.\n' >&2;exit 2; }
  printf 'double-installer %s\n' "$installer_version"
  exit 0
fi
# Help is dispatched before dependencies, network access or state mutation.
for argument in "${@:2}"; do
  case "$argument" in --help|--explain|-h) explain_command "$command_name" | format_explanation true; exit 0 ;; esac
done
[ "$command_name" != install ] || command_name=download
action_indent=''
# Internal context passed only to the per-installation update subprocess.
if [ "$command_name" = update ] && [ "${DOUBLE_INSTALLER_NESTED_UPDATE:-}" = 1 ];then action_indent='    ';fi
action_colors=false
case "$command_name" in
  add|dev|update|update-all)
    if [ -t 1 ] && [ "${TERM:-}" != dumb ] && [ -z "${NO_COLOR+x}" ];then action_colors=true;fi ;;
esac
case "$command_name" in
  help|--help|-h) usage | format_explanation ;;
  explain|--explain) [ "$#" -eq 1 ] || usage_error 'explain accepts no arguments.';explain_all | format_explanation ;;
  doctor)
    [ "$#" -eq 1 ] || usage_error 'doctor accepts no arguments.'
    doctor
    ;;
  releases|download)
    shift
    machine='' channel='stable' version='' all=false explicit_channel=false
    if [ "$command_name" = download ] && [ "$#" -eq 0 ]; then all=true; fi
    while [ "$#" -gt 0 ]; do
      if [ "$1" = --all ];then [ "$command_name" = download ] || usage_error '--all requires download/install';all=true;shift;continue;fi
      [ "$#" -ge 2 ] || usage_error "Missing value for $1"
      case "$1" in
        --machine) machine=$(resolve_machine "$2") ;;
        --channel) channel="$2";explicit_channel=true ;;
        --version) [ "$command_name" = download ] || usage_error '--version requires download'; version="$2" ;;
        *) usage_error "Unknown option: $1" ;;
      esac
      shift 2
    done
    case "$channel" in stable|rc) ;; *) usage_error 'Published channel must be stable or rc; use dev --source DIR for local development.' ;; esac
    [ -z "$machine" ] || [[ "$machine" =~ ^[a-z0-9][a-z0-9-]*$ ]] || usage_error 'Invalid machine identifier.'
    [ -z "$version" ] || [[ "$version" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || usage_error 'Invalid numeric version.'
    [ "$command_name" != download ] || [ "$all" = true ] || [ -n "$machine" ] || usage_error 'download requires --machine.'
    doctor >/dev/null || fail 'Install missing dependencies before proceeding.'
    work_dir=$(mktemp -d "${TMPDIR:-/tmp}/double-installer.XXXXXX")
    if [ "$all" = true ];then
      [ -z "$machine$version" ] && [ "$explicit_channel" = false ] || usage_error '--all cannot be combined with --machine, --version or --channel.'
      download_all;exit $?
    fi
    release_catalog
    if [ "$command_name" = releases ]; then
      if [ "$(jq 'length' "$work_dir/catalog.json")" -eq 0 ]; then
        printf 'No published %s machine releases available.\n' "$channel"
      else
        {
          printf 'MACHINE\tVERSION\tCHANNEL\tTAG\n'
          jq -r '.[] | [.machine,.version,.channel,.tag] | @tsv' "$work_dir/catalog.json"
        } | format_releases
      fi
    else
      download_release
    fi
    ;;
  dev)
    shift
    project='' machine='' source='' agent='' yes=false
    integration_scope=project;add_agents=();selected_agents=()
    if [ "${1:-}" = --self ];then
      shift
      if [ "${1:-}" = --yes ];then yes=true;shift;fi
      [ "$#" -eq 0 ] || usage_error 'Usage: dev --self [--yes]'
      doctor >/dev/null || fail 'Missing dependencies.'
      work_dir=$(mktemp -d "${TMPDIR:-/tmp}/double-installer.XXXXXX")
      dev_self
      exit 0
    fi
    while [ "$#" -gt 0 ];do
      if [ "$1" = --yes ];then yes=true;shift;continue;fi
      # A bare --project selects the current directory; do not consume the
      # following option as a directory name.
      if [ "$1" = --project ] && { [ "$#" -eq 1 ] || [[ "$2" == -* ]]; };then
        project="$PWD";shift;continue
      fi
      [ "$#" -ge 2 ] || usage_error "Missing value for $1"
      case "$1" in
        --source) source="$2" ;; --project) project="$2" ;;
        --machine) machine=$(resolve_machine "$2") ;; --agent) agent="$2" ;;
        *) usage_error "Unknown option: $1" ;;
      esac
      shift 2
    done
    [ -n "$project" ] && [ -n "$source" ] && [ -n "$machine" ] || usage_error 'dev requires --source, --project and --machine.'
    [[ "$machine" =~ ^[a-z0-9][a-z0-9-]*$ ]] || usage_error 'Invalid machine identifier.'
    case "$agent" in ''|codex|claude) ;; *) usage_error 'Supported agents: codex, claude.' ;; esac
    doctor >/dev/null || fail 'Missing dependencies.'
    work_dir=$(mktemp -d "${TMPDIR:-/tmp}/double-installer.XXXXXX")
    project_init
    select_agents;add_agents=("${selected_agents[@]}")
    dev_machine
    ;;
  add|remove)
    shift
    project='' machine='' version='' channel='' yes=false global=false agent='' all=false
    integration_scope=project;add_agents=();selected_agents=()
    while [ "$#" -gt 0 ]; do
      if [ "$1" = --global ];then global=true;shift;continue;fi
      if [ "$1" = --all ];then [ "$command_name" = add ] || usage_error '--all is only for add';all=true;shift;continue;fi
      if [ "$1" = --yes ]; then
        yes=true;shift;continue
      fi
      # A bare --project selects the current directory; do not consume the
      # following option as a directory name.
      if [ "$1" = --project ] && { [ "$#" -eq 1 ] || [[ "$2" == -* ]]; };then
        project="$PWD";shift;continue
      fi
      [ "$#" -ge 2 ] || usage_error "Missing value for $1"
      case "$1" in
        --project) project="$2" ;; --machine) machine=$(resolve_machine "$2") ;;
        --agent) agent="$2" ;;
        --version) [ "$command_name" = add ] || usage_error '--version is only for add';version="$2" ;;
        --channel) [ "$command_name" = add ] || usage_error '--channel is only for add';channel="$2" ;;
        *) usage_error "Unknown option: $1" ;;
      esac
      shift 2
    done
    [ "$global" = true ] || [ -n "$project" ] || usage_error "Provide --project or --global."
    if [ "$command_name" = remove ];then [ -n "$machine" ] || usage_error 'Provide --machine.';fi
    [ "$all" = false ] || [ -z "$machine" ] || usage_error '--all conflicts with --machine.'
    if [ "$command_name" = add ] && [ -z "$machine" ];then [ -z "$version" ] || usage_error '--version requires --machine.';fi
    [ -z "$machine" ] || [[ "$machine" =~ ^[a-z0-9][a-z0-9-]*$ ]] || usage_error 'Invalid machine.'
    case "$channel" in ''|stable|rc) ;; *) usage_error 'Published channel must be stable or rc; use dev --source DIR for local development.' ;; esac
    [ -z "$version" ] || [[ "$version" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || usage_error 'Invalid version.'
    doctor >/dev/null || fail 'Missing dependencies.'
    work_dir=$(mktemp -d "${TMPDIR:-/tmp}/double-installer.XXXXXX")
    case "$agent" in ''|codex|claude) ;; antigravity) [ "$global" = true ] || usage_error '--agent antigravity requires --global; project skills use the shared root.' ;; *) usage_error 'Supported agents: codex, claude, antigravity.' ;; esac
    if [ "$global" = true ];then
      [ -z "$project" ] || usage_error '--global conflicts with --project'
      [ -z "$version" ] || usage_error '--version is currently supported only for project add.'
      if [ "$command_name" = add ];then global_add;else global_remove;fi
    elif [ "$command_name" = add ];then
      project_init
      select_agents;add_agents=("${selected_agents[@]}")
      if [ -n "$machine" ];then add_machine;else project_add_all;fi
    else
      [ -z "$agent" ] || usage_error '--agent on remove requires --global; project remove detaches all registered agents.'
      remove_machine
    fi
    ;;
  status)
    shift;status_json=false;project=''
    while [ "$#" -gt 0 ];do
      case "$1" in
        --json) [ "$status_json" = false ] || usage_error 'Duplicate --json';status_json=true;shift ;;
        --project)
          if [ "$#" -eq 1 ] || [[ "$2" == -* ]];then project="$PWD";shift
          else project="$2";[ -n "$project" ] || usage_error 'Project must be an existing directory.';shift 2;fi ;;
        *) usage_error 'Usage: status [--project [DIR]] [--json]' ;;
      esac
    done
    [ -z "$project" ] || project_init
    type -P jq >/dev/null 2>&1 || fail 'Install jq to read local status.'
    state_init;registry_check
    no_symlinks "$state/releases"
    status_project=${project:-$(pwd -P)}
    hardlinked_skills=$(project_hardlinked_skills "$status_project" | jq -cs 'sort_by(.path)')
    color_reset='' color_heading='' color_stable='' color_rc='' color_dev='' color_muted=''
    if [ "$status_json" = false ] && [ -t 1 ] && [ "${TERM:-}" != dumb ] && [ -z "${NO_COLOR+x}" ]; then
      color_reset=$'\033[0m';color_heading=$'\033[1;36m'
      color_stable=$'\033[32m';color_rc=$'\033[33m';color_dev=$'\033[35m';color_muted=$'\033[2m'
    fi
    if [ "$status_json" = false ] && [ -z "$project" ]; then printf '%sDownloaded machine archives:%s\n' "$color_heading" "$color_reset"; fi
    archive_count=0;archive_json='';archive_separator=''
    for cached in "$state/releases/"*; do
      [ -z "$project" ] || break
      [ -d "$cached" ] && [ ! -L "$cached" ] || continue
      tag=${cached##*/}
      [[ "$tag" =~ ^(machine-[a-z0-9-]+|double-agent)-([0-9]+\.[0-9]+\.[0-9]+)(-(rc|dev))?$ ]] || continue
      machine=${BASH_REMATCH[1]};version=${BASH_REMATCH[2]};channel=${BASH_REMATCH[4]:-stable}
      archive="$cached/double-$tag.tar.gz"
      [ -f "$archive" ] && [ ! -L "$archive" ] || continue
      if [ "$status_json" = true ]; then
        archive_row=$(jq -cn --arg machine "$machine" --arg version "$version" --arg channel "$channel" --arg archive "$archive" \
          '{machine:$machine,version:$version,channel:$channel,archive:$archive}')
        archive_json="$archive_json$archive_separator$archive_row";archive_separator=','
        continue
      fi
      if [ "$archive_count" -eq 0 ]; then
        printf '%s  %-32s  %-14s  %-7s  %s%s\n' "$color_heading" 'MACHINE' 'VERSION' 'CHANNEL' 'ARCHIVE' "$color_reset"
        printf '  %-32s  %-14s  %-7s  %s\n' '-------' '-------' '-------' '-------'
      fi
      case "$channel" in stable) channel_color=$color_stable ;; rc) channel_color=$color_rc ;; dev) channel_color=$color_dev ;; esac
      printf '  %-32s  %-14s  %s%-7s%s  %s\n' "$machine" "$version" "$channel_color" "$channel" "$color_reset" "$archive"
      archive_count=$((archive_count + 1))
    done
    if [ "$status_json" = true ]; then
      if [ -f "$registry" ]; then
        # Bash opens Unicode paths; native Windows jq --slurpfile does not.
        jq -M --arg project "$project" --argjson archives "[$archive_json]" --argjson links "$hardlinked_skills" \
          '{archives:$archives,installations:[.installations[] | select($project=="" or ((.scope // "project")=="project" and .project==$project))]}
           + (if $links == [] then {} else {hardlinked_skills:$links} end)' < "$registry"
      else
        jq -Mn --argjson archives "[$archive_json]" --argjson links "$hardlinked_skills" \
          '{archives:$archives,installations:[]} + (if $links == [] then {} else {hardlinked_skills:$links} end)'
      fi
    else
      [ -n "$project" ] || [ "$archive_count" -gt 0 ] || printf '%sNo downloaded machine archives.%s\n' "$color_muted" "$color_reset"
      if [ -n "$project" ];then printf '%sProject: %s%s\n' "$color_heading" "$project" "$color_reset";fi
      printf '\n%sRegistered installations:%s\n' "$color_heading" "$color_reset"
      if [ ! -f "$registry" ] || [ "$(jq --arg project "$project" '[.installations[] | select($project=="" or ((.scope // "project")=="project" and .project==$project))] | length' "$registry")" -eq 0 ];then
        printf '%sNo registered installations.%s\n' "$color_muted" "$color_reset"
      else
        jq -r --arg project "$project" --arg heading "$color_heading" --arg reset "$color_reset" \
          --arg stable "$color_stable" --arg rc "$color_rc" --arg dev "$color_dev" '
          [.installations[] | select($project=="" or ((.scope // "project")=="project" and .project==$project))] | group_by(.project) | .[] |
          ("  " + $heading + .[0].project + $reset),
          (sort_by(.machine)[] | "    - " + .machine + "  " + .version + "  (" +
            ({stable:$stable,rc:$rc,dev:$dev}[.channel]) + .channel + $reset + ")" +
            (if .source.type=="development" then "  source: " + .source.path else "" end))
        ' "$registry"
      fi
      if [ "$hardlinked_skills" != '[]' ];then
        printf '\n%sHardlinked project skills:%s\n' "$color_heading" "$color_reset"
        printf '  %s\n' "$status_project"
        printf '%s\n' "$hardlinked_skills" | jq -r '.[] | "    - " + .path + " -> " + .source'
      fi
    fi
    ;;
  clean|backups-clean)
    shift;scope=backups;project='';machine='';keep_latest=false;yes=false
    if [ "$command_name" = clean ];then
      case "${1:-}" in all|backups|cache) scope=$1;shift ;; *) usage_error 'Expected clean all, backups or cache.' ;; esac
    fi
    while [ "$#" -gt 0 ];do
      case "$1" in
        --yes) yes=true ;;
        --keep-latest) keep_latest=true ;;
        --machine)
          [ -n "${2:-}" ] || usage_error 'Missing machine ID.'
          machine=$(resolve_machine "$2");shift ;;
        --project)
          [ "$scope" = backups ] || usage_error 'Only clean backups supports --project; cache is shared.'
          project="$PWD"
          if [ "$#" -gt 1 ] && [[ "$2" != -* ]];then project="$2";shift;fi
          [ -n "$project" ] || usage_error 'Empty project path.' ;;
        *) usage_error "Unknown cleanup option: $1" ;;
      esac
      shift
    done
    doctor >/dev/null || fail 'Missing dependencies.'
    work_dir=$(mktemp -d "${TMPDIR:-/tmp}/double-installer.XXXXXX")
    [ -z "$project" ] || project_init
    clean_selected
    ;;
  update|update-all)
    shift;project='' machine='' channel='' version='' yes=false global=false agent='' all=false
    while [ "$#" -gt 0 ]; do
      case "$1" in
        --global) [ "$command_name" = update ] || usage_error '--global is for update';global=true;shift;continue ;;
        --all) [ "$command_name" = update ] || usage_error '--all is for update';all=true;shift;continue ;;
      esac
      # A bare --project selects the current directory; do not consume the
      # following option as a directory name.
      if [ "$1" = --project ] && { [ "$#" -eq 1 ] || [[ "$2" == -* ]]; };then
        [ "$command_name" != update-all ] || usage_error 'update-all does not accept --project'
        project="$PWD";shift;continue
      fi
      [ "$#" -ge 2 ] || usage_error "Missing value for $1"
      case "$1" in
        --agent) agent="$2" ;;
        --project) [ "$command_name" != update-all ] || usage_error 'update-all does not accept --project';project="$2" ;;
        --machine) [ "$command_name" != update-all ] || usage_error 'update-all does not accept --machine';machine=$(resolve_machine "$2") ;;
        --channel) channel="$2" ;;
        *) usage_error "Unknown option: $1" ;;
      esac;shift 2
    done
    [ -z "$machine" ] || [[ "$machine" =~ ^[a-z0-9][a-z0-9-]*$ ]] || usage_error 'Invalid machine identifier.'
    [ "$all" = false ] || [ -z "$machine" ] || usage_error '--all conflicts with --machine.'
    case "$channel" in ''|stable|rc) ;; *) usage_error 'Published channel must be stable or rc; use dev --source DIR for local development.' ;; esac
    doctor >/dev/null || fail 'Missing dependencies.'
    work_dir=$(mktemp -d "${TMPDIR:-/tmp}/double-installer.XXXXXX")
    [ -z "$agent" ] || [ "$global" = true ] || usage_error '--agent requires --global.'
    if [ "$global" = true ];then
      [ -z "$project" ] || usage_error '--global conflicts with --project'
      global_update
    elif [ "$command_name" = update ] && [ -n "$project" ]; then
      if [ -n "$machine" ];then update_machine;else project_update_all;fi
    else
      [ -z "$machine" ] || usage_error '--machine requires --project or --global.'
      state_init;registry_check
      [ -f "$registry" ] || { action_printf warning 'No registered installations.\n';exit 0; }
      script_path="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)/$(basename "${BASH_SOURCE[0]}")"
      update_all
      exit "$?"
    fi
    ;;
  cron-add|cron-remove|uninstall-all)
    shift;yes=false schedule=''
    while [ "$#" -gt 0 ]; do
      case "$1" in
        --yes) [ "$command_name" = uninstall-all ] || usage_error '--yes is for uninstall-all';yes=true;shift ;;
        --schedule)
          [ "$command_name" = cron-add ] && [ "$#" -ge 2 ] || usage_error 'Provide cron-add --schedule EXPRESSION.'
          schedule="$2";shift 2 ;;
        *) usage_error "Unknown option: $1" ;;
      esac
    done
    doctor >/dev/null || fail 'Missing dependencies.'
    work_dir=$(mktemp -d "${TMPDIR:-/tmp}/double-installer.XXXXXX")
    case "$command_name" in
      cron-add) [ -n "$schedule" ] || usage_error 'Provide --schedule';cron_create "$schedule" ;;
      cron-remove) state_init;mutation_begin;cron_remove_owned ;;
      uninstall-all) uninstall_everything ;;
    esac
    ;;
  *) usage_error "Unknown command: $command_name" ;;
esac
