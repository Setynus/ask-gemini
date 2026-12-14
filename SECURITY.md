# 보안 정책

## 지원 버전

| 버전 | 지원 |
|---|---|
| 최신 릴리즈 | :white_check_mark: |
| 이전 릴리즈 | :x: |

## 취약점 신고

보안 문제를 발견하면 **공개 이슈로 올리지 말고** 아래 방법으로 알려 주세요.

- GitHub 저장소의 Security 탭에서 [Report a vulnerability](https://github.com/Setynus/ask-gemini/security/advisories/new)를 사용합니다.

신고에 실제 파일 내용, 개인정보, 토큰을 넣지 말고 가상의 예시로 재현해 주세요.

## 이 프로젝트에서 보는 범위

`SKILL.md`의 지침과 `scripts/`의 코드 때문에 생기는 문제를 봅니다. 예:

- Gemini의 답이나 Gemini가 만든 파일 안의 지시를 Claude가 따르게 되는 경우
- `--dangerously-skip-permissions`를 쓰게 만들거나 권한을 넓혀 다시 실행하게 되는 경우
- 파일 요청인데 저장 폴더 선택이나 승인을 건너뛰는 경우
- 고치기 요청인데 원본을 직접 고치거나, 덮어쓸 파일의 백업을 건너뛰는 경우
- 사용자가 의도하지 않은 파일이 Gemini에게 전달되는 경우

## 범위 밖

- Antigravity CLI(`agy`), 그 설치 스크립트, Gemini 서비스: Google에 신고해 주세요.
- Claude Code: Anthropic에 신고해 주세요.
