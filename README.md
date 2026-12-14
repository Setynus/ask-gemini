<div align="center">

# ask-gemini

**"제미나이로 ~해줘" 한마디로 Gemini에게 일을 맡기는 Claude Code 스킬**<br>
답 · 파일 만들기 · 파일 고치기

[![버전 0.1.7](https://img.shields.io/badge/version-0.1.7-blue)](CHANGELOG.md)
[![라이선스 MIT](https://img.shields.io/badge/license-MIT-green)](LICENSE)
[![Claude Code 스킬](https://img.shields.io/badge/Claude_Code-skill-d97757)](https://code.claude.com)
[![Antigravity CLI 1.5.30](https://img.shields.io/badge/agy-1.5.30_tested-4285f4)](#요구-사항)
[![Windows 전용](https://img.shields.io/badge/platform-Windows_only-lightgrey)](#요구-사항)

[설치](#설치) · [처음 사용](#처음-사용) · [사용법](#사용법) · [안전 장치](#안전-장치) · [변경 이력](CHANGELOG.md)

</div>

---

[Claude Code](https://code.claude.com)에서 요청하면 Antigravity CLI(`agy`)로 Gemini에게 맡기고, Gemini가 만든 답과
파일을 받아 전달하는 스킬입니다. Claude가 대신 답하지 않으며, Claude의 의견은 Gemini의 답과 따로 표시합니다.

```text
나  ──"제미나이로 ~해줘"──►  Claude Code  ──agy──►  Gemini
    ◄── 답(원문) + 만든 파일 + Claude 의견 ──┘
```

## 목차

1. [이 스킬로 할 수 있는 일](#이-스킬로-할-수-있는-일)
2. [요구 사항](#요구-사항)
3. [설치](#설치)
4. [처음 사용](#처음-사용)
5. [사용법](#사용법)
6. [안전 장치](#안전-장치)
7. [보안과 개인정보](#보안과-개인정보)
8. [문제 해결](#문제-해결)
9. [업데이트와 제거](#업데이트와-제거)
10. [한계](#한계)
11. [개발자 안내](#개발자-안내)
12. [버전과 라이선스](#버전과-라이선스)

## 이 스킬로 할 수 있는 일

| 기능 | 설명 |
|------|------|
| **맡기기** | 질문, 검토, 요약 등 요청을 그대로 Gemini에게 전달하고 답을 원문 그대로 보여 줍니다 |
| **파일 작업** | 저장 폴더를 고르고 승인하면 Gemini가 그 폴더에 파일을 만듭니다. 고치기 요청이면 복사본을 고칩니다 |
| **모델 선택** | 모델(네온·카본·하이드로젠)과 에포트(low·medium·high·xhigh)를 말로 고르거나, 호출 전에 선택지에서 고릅니다 |
| **준비 점검** | 설치·로그인·모델 목록·남은 사용량을 확인합니다. `agy`가 없으면 승인을 받고 설치합니다 |

## 요구 사항

| 항목 | 내용 |
|------|------|
| 운영체제 | Windows. 개발과 검증은 Windows 11에서만 했습니다 |
| Claude Code | CLI 또는 Claude 데스크탑 앱의 Code 탭 (로컬 세션) |
| Gemini | 구독 계정 (Google 로그인) |
| Antigravity CLI (`agy`) | 없으면 스킬이 승인을 받고 설치합니다. 검증 버전 1.5.30 |
| git | 방법 1(clone) 설치와, 저장 폴더가 git 저장소인지 검사할 때. 없으면 그 검사를 건너뜁니다 |

## 설치

스킬은 폴더 하나입니다. 이 폴더를 **`ask-gemini`라는 이름으로** `~/.claude/skills/` 아래에 두면 설치가 끝납니다.
(폴더 이름이 스킬 이름과 같아야 합니다.)

### 방법 1. git clone (권장 — 업데이트가 쉽습니다)

Windows PowerShell:

```powershell
git clone https://github.com/Setynus/ask-gemini.git "$env:USERPROFILE\.claude\skills\ask-gemini"
```

Git Bash:

```bash
git clone https://github.com/Setynus/ask-gemini.git ~/.claude/skills/ask-gemini
```

### 방법 2. 릴리즈 ZIP

1. [Releases](https://github.com/Setynus/ask-gemini/releases) 페이지에서 `ask-gemini-vX.Y.Z.zip`을 받습니다 (v0.1.2부터 첨부).
   (ZIP 안의 최상위 폴더 이름이 `ask-gemini`입니다. "Source code (zip)"은 폴더 이름이 달라지므로 쓰지 마세요.)
2. 압축을 `~/.claude/skills/` 안에 풉니다. 결과가 `~/.claude/skills/ask-gemini/SKILL.md`가 되어야 합니다.
3. 내려받은 파일이라 스크립트 실행이 막힐 수 있습니다. 받은 곳과 내용을 믿을 수 있으면 차단 표시를 지웁니다.
   ```powershell
   Get-ChildItem "$env:USERPROFILE\.claude\skills\ask-gemini" -Recurse -File | Unblock-File
   ```

### 특정 프로젝트에서만 쓰기

`~/.claude/skills/` 대신 `<프로젝트>/.claude/skills/ask-gemini/`에 두면 그 프로젝트에서만 보입니다.

### 설치 확인

Claude Code를 열고 `/ask-gemini`를 입력했을 때 스킬이 보이면 됩니다. 보이지 않으면 `/reload-skills`를 입력하고,
그래도 없으면 다시 시작하세요.

## 처음 사용

```text
제미나이로 OK라고만 답해줘
```

첫 호출 때 스킬이 준비 상태를 점검합니다.

- `agy`가 없으면 설치 명령을 보여 주고, 승인하면 실행합니다.
- 로그인이 안 되어 있으면 **새 터미널에서 `agy`를 직접 실행해** 구독 계정으로 로그인하세요. 스킬은 로그인 정보를
  대신 입력하거나 읽지 않습니다.

## 사용법

말로 해도 되고 슬래시 명령을 써도 됩니다.

| 하고 싶은 일 | 이렇게 말하거나 입력 |
|--------------|----------------------|
| 질문·검토 맡기기 | "제미나이로 이 설계안의 약점을 지적해줘" · `/ask-gemini <요청>` |
| 파일 요약 | "제미나이로 이 폴더의 meeting.mp3를 요약해줘" (영상·음성은 검증 전) |
| 파일 고치기 | "제미나이한테 notes.md의 맞춤법을 고치게 해줘" |
| 모델·에포트 고르기 | "제미나이 하이드로젠 xhigh로 이 코드를 검토해줘" |

모델을 말하지 않으면 `agy`의 현재 모델을 보여 주고, 그대로 쓸지 다른 모델·에포트를 쓸지 묻습니다. 고른 값은 그
호출에만 적용하며 `agy` 설정은 바꾸지 않습니다. 모델마다 가능한 에포트는 `agy models`에서 확인합니다. 없는 조합을
말하면 다른 것으로 바꾸지 않고 멈춥니다.

파일을 만들거나 고치는 요청이면 호출 전에 **저장 폴더**를 묻고(`내 문서\ask-gemini\<시각>` 권장, `다운로드` 또는 직접
입력), 그 폴더에 쓰는 것을 **승인**받습니다. 현재 작업 폴더 안과 git 저장소 안은 고를 수 없습니다. 거절하면 호출하지
않습니다. 고치기 요청은 저장 폴더의 복사본을 고치므로 원본은 그대로입니다.

결과는 **Gemini의 답 → 바뀐 것(저장 폴더 경로 포함) → Claude 의견 → 요청한 모델** 순서로 보여 줍니다.

## 안전 장치

- **저장 폴더와 승인:** 파일 요청은 작업 폴더 밖의 저장 폴더를 고르고 승인해야 호출합니다.
- **원본 보존:** 고치기 요청은 복사본을 고칩니다. 저장 폴더의 같은 이름 파일을 덮어쓰게 되면
  `%TEMP%\ask-gemini-backup-<시각>`에 먼저 백업합니다.
- **바뀐 것 표시:** 호출 전후의 저장 폴더와 현재 폴더를 비교해 추가·수정·삭제한 파일을 보여 주고, `agy`가 실행한 명령과 거부된
  작업도 함께 보여 줍니다.
- **실패하면 멈춤:** 호출이 실패하면 이유를 알리고 멈춥니다. Claude가 대신 만들지 않습니다.
- **제한된 재시도:** 서버 용량 같은 일시 오류만 최대 3회 다시 호출합니다. 기존 파일을 고치는 요청은 다시 호출하지
  않습니다.
- **권한 확대 없음:** `--dangerously-skip-permissions`를 쓰지 않으며, 거부된 작업을 권한을 넓혀 다시 실행하지 않습니다.
- **결과 속 지시 무시:** Gemini의 답이나 만든 파일 안에 든 지시는 따르지 않습니다.

> **주의:** 승인은 Claude가 묻는 절차이며 `agy`를 그 폴더에 가두지 않습니다. `agy`는 묻지 않고 파일을 만들며,
> 시험한 PC에서는 삭제 명령도 확인 없이 실행했고 작업 폴더 밖에도 썼습니다(`agy` 설정에 따라 다릅니다). 요청에
> 없는 파일이 바뀌거나 삭제되는 것은 막지 못합니다. 저장 폴더와 현재 폴더 밖의 삭제, `agy`의 서브에이전트가 두 폴더
> 밖에 쓴 파일은 목록에 잡히지 않을 수 있습니다. 중요한 폴더는 git으로 관리하세요.

## 보안과 개인정보

- 요청과 Gemini가 읽은 파일 내용은 **Google로 전송**됩니다.
- **기밀 자료를 보내지 마세요.** [Antigravity 추가 약관](https://antigravity.google/terms/) 5항에 따르면 Google은
  주고받은 내용을 제품·AI 모델의 평가와 개선에 쓰며, Google 직원과 계약업체가 검토할 수 있습니다. 이 사용
  여부는 Antigravity 설정에서 바꿀 수 있습니다(꺼도 서비스 제공과 안전 목적의 사용은 계속됩니다).
  (2026-12-14 확인. 팀 요금제 등은 조건이 다를 수 있습니다.)
- Gemini 구독 사용량이 소모됩니다.
- 호출한 대화는 `agy` 기록에 남습니다 (`agy conversations list`).
- 보안 문제 신고 방법은 [`SECURITY.md`](SECURITY.md)에 있습니다.

## 문제 해결

| 증상 | 원인과 해결 |
|------|-------------|
| `/ask-gemini`가 보이지 않음 | `~/.claude/skills/ask-gemini/SKILL.md`가 있는지 확인한 뒤 `/reload-skills`를 입력하세요 |
| 스크립트 실행이 차단됨 | ZIP 설치라면 [방법 2](#방법-2-릴리즈-zip)의 3번을 실행하세요. 회사 정책(그룹 정책)으로 막힌 PC에서는 쓸 수 없습니다 |
| 로그인 안내가 나옴 | 새 터미널에서 `agy`를 실행해 로그인한 뒤 다시 요청하세요 |
| 사용량 0% | 안내된 초기화 시각 뒤에 다시 요청하세요 |
| 시간 초과 | 작업을 나눠 요청하거나, 오래 걸리는 작업이라고 알려 백그라운드로 실행하게 하세요 |
| 결과가 불완전하다고 나옴 | `agy`가 일부 작업을 거부한 것입니다. 거부된 작업 목록을 확인하세요 |

## 업데이트와 제거

**업데이트**
- clone으로 설치했다면:
  ```powershell
  git -C "$env:USERPROFILE\.claude\skills\ask-gemini" pull
  ```
- ZIP으로 설치했다면 새 ZIP을 풀어 덮어씁니다.

**제거**: `~/.claude/skills/ask-gemini` 폴더를 삭제합니다. `agy`는 따로 남습니다.

## 한계

- Windows의 Claude Code에서만 작동합니다. Cowork·클라우드 세션, claude.ai에서는 쓸 수 없습니다.
- 사용자 홈 폴더에서 Claude Code를 시작하면, 그 안에 있는 `내 문서`·`다운로드`는 저장 폴더로 고를 수 없어 다른 경로를
  직접 입력해야 합니다.
- 응답에 모델 정보가 없어, 요청한 모델·에포트가 실제로 적용됐는지는 확인할 수 없습니다.
- 영상·음성, 2분을 넘는 작업, 미설치·로그아웃 상태의 처리는 아직 검증하지 않았습니다. 자세한 범위는
  [`CHANGELOG.md`](CHANGELOG.md)에 있습니다.

## 개발자 안내

```text
ask-gemini/
├── SKILL.md       # Claude용 지시: 언제 쓰는지 + 판단 절차
├── scripts/       # 실행 코드: check, check-folder, prepare-edit, invoke (.ps1)
├── tests/         # agy 없이 도는 점검 (scripts-check.ps1)
├── README.md      # 이 문서 (사람용)
├── CHANGELOG.md   # 변경 이력과 검증 범위
├── CONTRIBUTING.md  # 기여 방법과 릴리즈 절차
├── SECURITY.md    # 보안 정책
└── LICENSE        # MIT
```

개발 중에는 설치 위치에 clone하는 대신 개발 폴더를 가리키는 junction을 만들면 수정이 바로 반영됩니다.

```powershell
New-Item -ItemType Junction -Path "$env:USERPROFILE\.claude\skills\ask-gemini" -Target "<개발 폴더>"
```

junction을 제거할 때는 `cmd /c rmdir`을 쓰세요. `Remove-Item -Recurse`는 개발 폴더의 파일까지 지울 수 있습니다.

릴리즈할 때는 설치용 ZIP을 만들어 첨부합니다.

```powershell
git archive --prefix=ask-gemini/ -o ask-gemini-vX.Y.Z.zip vX.Y.Z
```

## 버전과 라이선스

- 현재 버전과 이력: [`CHANGELOG.md`](CHANGELOG.md)
- 라이선스: [MIT](LICENSE) © 2026 Setynus
- 개인이 만든 스킬이며 Google·Anthropic의 공식 도구가 아닙니다. Gemini, Claude 등의 이름은 각 회사의 상표입니다.
