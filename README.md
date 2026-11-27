# 클로드 체크

Claude 사용량(5시간·주간), 시동어 스킬, 스킬과 에이전트, 컴퓨터의 CPU·GPU·RAM, 연결된 앱을 한눈에 보여 주는 바탕화면 위젯입니다.
Mac 버전과 Windows 버전이 따로 있습니다.

## Mac

### 설치 (터미널 한 줄)

터미널 앱을 열고 아래 한 줄을 붙여 넣은 뒤 Return을 누르세요.

```bash
curl -fsSL https://raw.githubusercontent.com/yongyong-95/claude-check/main/install.sh | bash
```

- 받기, 서명 확인, 응용 프로그램 폴더에 설치, 실행까지 자동으로 합니다.
- 터미널로 받기 때문에 "Apple이 확인할 수 없음" 경고 없이 열립니다.
- 업데이트할 때도 같은 한 줄을 다시 실행하면 됩니다.

### 필요한 것

- macOS 14 Sonoma 이상 (Apple Silicon, Intel 모두 가능)
- Claude 데스크톱 앱 (Code 탭을 한 번 열어 두기)
- Pro 또는 Max 계정 로그인

### 처음 쓸 때

클로드 체크가 열리면 "Claude Code 연결하기"를 누르세요. Claude 설정에 연결 훅이 추가되고, 기존 설정은 백업됩니다.
사용량 확인은 Claude Code의 무료 조회만 써서 사용량을 소모하지 않습니다. 로그인 정보는 읽지 않습니다.

### 지우기

1. 클로드 체크의 톱니바퀴 > "연결 해제" (Claude 설정이 원래대로 돌아갑니다)
2. 응용 프로그램 폴더에서 "클로드 체크"를 휴지통으로 옮기기

## Windows

Windows 10·11(64비트)용입니다. [Windows 릴리스](https://github.com/yongyong-95/claude-check/releases/tag/windows-v2.0)에서 받으세요.

### 설치

1. [ClaudeCheck-Setup-2.0.exe](https://github.com/yongyong-95/claude-check/releases/download/windows-v2.0/ClaudeCheck-Setup-2.0.exe)를 받아 실행합니다.
2. "Windows의 PC 보호" 창이 뜨면 "추가 정보" → "실행"을 누릅니다. Microsoft 서명이 없는 개인 배포 앱이라 처음 한 번 뜹니다.
3. 위젯이 뜨면 왼쪽 아래 "Claude Code 연결하기"를 누릅니다.

설치 파일이 막히면 [ClaudeCheck-2.0-portable.zip](https://github.com/yongyong-95/claude-check/releases/download/windows-v2.0/ClaudeCheck-2.0-portable.zip)을 풀고 `ClaudeCheck.exe`를 실행하세요.

### 필요한 것

- Windows 10 또는 11 (64비트)
- Claude 데스크톱 앱 또는 Claude Code, 유료 플랜 로그인
- Git for Windows (Claude Code를 쓰고 있다면 이미 있습니다)

자세한 사용법과 제거 방법은 [설치방법.txt](https://github.com/yongyong-95/claude-check/releases/download/windows-v2.0/설치방법.txt)에 있습니다.
