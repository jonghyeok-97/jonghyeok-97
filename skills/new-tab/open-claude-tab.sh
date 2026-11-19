#!/bin/bash
# Ghostty 앞쪽 창에 새 탭을 열고 claude 를 실행한다.
# 사용법: open-claude-tab.sh [작업 디렉터리] [claude 에 넘길 인자...]
set -euo pipefail

dir="${1:-$PWD}"
shift || true

cmd="claude"
for arg in "$@"; do
  cmd+=" $(printf '%q' "$arg")"
done

osascript - "$dir" "$cmd" <<'APPLESCRIPT'
on run argv
  set workDir to item 1 of argv
  set claudeCmd to item 2 of argv
  tell application "Ghostty"
    activate
    set cfg to new surface configuration
    set initial working directory of cfg to workDir
    set initial input of cfg to claudeCmd & linefeed
    if (count of windows) > 0 then
      new tab in front window with configuration cfg
    else
      new window with configuration cfg
    end if
  end tell
end run
APPLESCRIPT
