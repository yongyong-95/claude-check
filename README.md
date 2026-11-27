# 클로드 체크

Claude 사용량(5시간·주간), 시동어 스킬, 스킬과 에이전트, 이 Mac의 CPU·GPU·RAM, 연결된 앱을 한눈에 보여 주는 macOS 위젯입니다.

## 설치 (터미널 한 줄)

터미널 앱을 열고 아래 한 줄을 붙여 넣은 뒤 Return을 누르세요.

```bash
curl -fsSL https://raw.githubusercontent.com/yongyong-95/claude-check/main/install.sh | bash
```

- 받기, 서명 확인, 응용 프로그램 폴더에 설치, 실행까지 자동으로 합니다.
- 터미널로 받기 때문에 "Apple이 확인할 수 없음" 경고 없이 열립니다.
- 업데이트할 때도 같은 한 줄을 다시 실행하면 됩니다.

## 필요한 것

- macOS 14 Sonoma 이상 (Apple Silicon, Intel 모두 가능)
- Claude 데스크톱 앱 (Code 탭을 한 번 열어 두기)
- Pro 또는 Max 계정 로그인

## 처음 쓸 때

클로드 체크가 열리면 "Claude Code 연결하기"를 누르세요. Claude 설정에 연결 훅이 추가되고, 기존 설정은 백업됩니다.
사용량 확인은 Claude Code의 무료 조회만 써서 사용량을 소모하지 않습니다. 로그인 정보는 읽지 않습니다.

## 지우기

1. 클로드 체크의 톱니바퀴 > "연결 해제" (Claude 설정이 원래대로 돌아갑니다)
2. 응용 프로그램 폴더에서 "클로드 체크"를 휴지통으로 옮기기
