#!/bin/bash
# 클로드 체크 한 줄 설치.
#   curl -fsSL https://raw.githubusercontent.com/yongyong-95/claude-check/main/install.sh | bash
# Files that curl downloads get no "downloaded from the internet" mark, so macOS opens the app without the
# Gatekeeper prompt. The app's own code signature is still checked before it is installed.
set -euo pipefail

REPO="yongyong-95/claude-check"
URL="https://github.com/$REPO/releases/latest/download/ClaudeCheck-mac.zip"
NAME="클로드 체크.app"

say() { printf '\033[1m%s\033[0m\n' "$1"; }
fail() { printf '\033[31m%s\033[0m\n' "$1" >&2; exit 1; }

[ "$(uname)" = "Darwin" ] || fail "Mac에서만 설치할 수 있습니다."
version="$(sw_vers -productVersion)"
[ "${version%%.*}" -ge 14 ] || fail "macOS 14 Sonoma 이상이 필요합니다. 지금 이 Mac은 $version 입니다."

work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT

say "클로드 체크를 받는 중..."
curl -fL --progress-bar "$URL" -o "$work/app.zip" || fail "다운로드에 실패했습니다. 인터넷 연결을 확인해 주세요."
ditto -x -k "$work/app.zip" "$work/unzipped" || fail "받은 파일을 풀 수 없습니다. 다시 실행해 주세요."
app="$work/unzipped/$NAME"
[ -d "$app" ] || fail "받은 파일에 앱이 없습니다. 다시 실행해 주세요."
codesign --verify --deep --strict "$app" 2>/dev/null || fail "앱 서명 확인에 실패했습니다. 다시 실행해 주세요."

dest="/Applications"
[ -w "$dest" ] || { dest="$HOME/Applications"; mkdir -p "$dest"; }

# An older copy that is running is closed first, so the new one replaces it cleanly.
osascript -e 'quit app "클로드 체크"' >/dev/null 2>&1 || true
sleep 1
say "설치하는 중... ($dest)"
rm -rf "${dest:?}/$NAME"
ditto --noqtn "$app" "$dest/$NAME"
xattr -dr com.apple.quarantine "$dest/$NAME" 2>/dev/null || true

# Claude Code keeps its own login, apart from the desktop app's, and 클로드 체크 reads usage through it.
# Someone who only uses the desktop app has none yet, so it is set up once here, in this same terminal.
claude_bin="$(ls -t "$HOME/Library/Application Support/Claude/claude-code"/*/*/claude.app/Contents/MacOS/claude 2>/dev/null | head -1 || true)"
[ -x "$claude_bin" ] || claude_bin="$(command -v claude || true)"
if [ -z "$claude_bin" ]; then
    say "Claude 앱을 열고 Code 탭을 한 번 눌러 준 뒤, 이 한 줄을 다시 실행해 주세요. (Claude Code 준비가 필요합니다)"
elif ! "$claude_bin" auth status --json 2>/dev/null | grep -Eq '"loggedIn"[[:space:]]*:[[:space:]]*true'; then
    say "Claude Code 로그인이 한 번 필요합니다."
    echo "브라우저가 열리면 Claude 데스크톱 앱과 같은 계정으로 로그인하고 '승인'을 눌러 주세요."
    "$claude_bin" auth login --claudeai < /dev/tty || say "로그인을 마치지 못했습니다. 클로드 체크의 'Claude Code 로그인' 버튼으로 다시 할 수 있습니다."
else
    echo "Claude Code 로그인 확인됨."
fi

open "$dest/$NAME"
say "설치 완료! 클로드 체크가 열렸습니다."
echo "다음에 다시 설치하거나 업데이트할 때도 같은 한 줄을 실행하면 됩니다."
