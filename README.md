# ask-gemini

Claude Code에서 "제미나이로 ~해줘"라고 하면 Antigravity CLI(`agy`)로 Gemini에게 맡기고, Gemini가 만든 답과 파일을 받아 전달하는 스킬.

## 조건

- Windows의 Claude Code (CLI 또는 Desktop 앱 Code 탭)
- Gemini 구독 계정 (Google 로그인). `agy`가 없으면 스킬이 승인을 받고 설치한다.

## 설치

```powershell
New-Item -ItemType Junction -Path "$env:USERPROFILE\.claude\skills\ask-gemini" -Target "D:\ClaudeCode\GitHUB\ask-gemini"
```

## 사용

```
제미나이로 이 폴더의 meeting.mp3를 요약해줘
/ask-gemini 이 설계안의 약점을 지적해줘
제미나이 하이드로젠 xhigh로 이 코드를 검토해줘
```

모델(네온·카본·하이드로젠)과 에포트(low·medium·high·xhigh)를 말로 고를 수 있다. 말하지 않으면 `gemini-4-neon-medium`. 모델마다 가능한 에포트는 `agy models`에서 확인한다.

## 주의

- `agy`는 묻지 않고 현재 폴더의 파일을 만들고 고친다. 스킬은 고치기 요청이면 대상 파일을 `%TEMP%`에 백업하지만, 요청에 없는 파일이 바뀌는 것은 막지 못한다. 중요한 폴더는 git으로 관리하는 곳에서 쓴다.
- 요청과 읽은 파일 내용은 Google로 전송된다.
- Gemini 구독 사용량이 소모된다.
