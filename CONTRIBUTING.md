# 기여 안내

버그 신고와 제안은 GitHub Issues로, 변경은 Pull Request로 보내 주세요. 보안 문제는 [`SECURITY.md`](SECURITY.md)를
따라 주세요.

## 개발 환경

Windows의 Claude Code와 Antigravity CLI(`agy`), Gemini 구독 계정이 필요합니다. 개발 폴더를 junction으로 연결하면
수정이 바로 반영됩니다 ([README의 개발자 안내](README.md#개발자-안내)).

## 작업 방식

- 실행 코드는 `scripts/`에, 판단이 필요한 절차는 `SKILL.md`에 둡니다. `.ps1`은 **UTF-8 BOM**으로 저장합니다(BOM이
  없으면 Windows PowerShell 5.1에서 한글이 깨집니다).
- `scripts/`를 고치면 `tests/scripts-check.ps1`을 PowerShell 7과 5.1에서 실행합니다. `agy` 호출은 이 점검에 없으므로
  직접 실행해 확인하고, `CHANGELOG.md`에 `agy` 버전과 함께 **확인한 것**과 **확인하지 못한 것**을 나눠 적습니다.
- 시험 호출은 **빈 임시 폴더에서** 합니다. `agy`는 묻지 않고 현재 폴더에 파일을 씁니다.
- 시험에 쓴 대화만 ID를 지정해 지웁니다: `agy conversations clean <id>`
- `SKILL.md`의 `name`은 폴더 이름과 같은 `ask-gemini`여야 합니다.

## 릴리즈

1. `CHANGELOG.md`에 새 버전을 적고, `README.md`의 버전 배지와 `SKILL.md`의 `metadata.version`·`metadata.updated`를
   올립니다.
2. `main`에 합친 뒤 주석 태그(`git tag -a vX.Y.Z`)를 만들어 푸시합니다.
3. 설치용 ZIP을 만듭니다: `git archive --prefix=ask-gemini/ -o ask-gemini-vX.Y.Z.zip vX.Y.Z`
4. GitHub 릴리즈를 만들어 ZIP을 첨부하고, 본문은 `CHANGELOG.md`의 해당 절을 그대로 씁니다.

## 개인정보

이슈나 PR에 실제 파일, 대화 내용, 개인정보, 비밀번호, 토큰을 올리지 마세요. 재현에는 가상의 예시를 쓰세요.
