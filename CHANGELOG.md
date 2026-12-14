# Changelog

## v0.1.5 (2026-12-14)

- `SKILL.md` 헤더에 `license`, `compatibility`, `metadata`(버전·작성자·갱신일)와 저작권 주석을 추가했다.
- 릴리즈 절차에 `metadata.version`·`metadata.updated` 갱신을 넣었다.
- 스킬의 동작과 `description`은 바뀌지 않았다.

### 확인한 것

- skill-creator의 `quick_validate.py` 통과, YAML 헤더 파싱 성공.

### 확인하지 못한 것

- 헤더 변경 뒤 Claude Code가 스킬을 그대로 인식하고 자동으로 반응하는지
- 이전 버전의 "확인하지 못한 것" 항목은 그대로

## v0.1.4 (2026-12-14)

- `SECURITY.md`와 `CONTRIBUTING.md`를 추가하고 README에 연결했다.
- GitHub 저장소를 공개로 전환한다.
- `SKILL.md`의 동작은 바뀌지 않았다.

### 확인한 것

- 릴리즈 시점까지의 커밋·태그 작성자 주소는 GitHub noreply 주소뿐이다.

### 확인하지 못한 것

- 공개 전환 뒤의 비로그인 clone·ZIP 내려받기 (전환 후에 확인)
- v0.1.2·v0.1.3의 "확인하지 못한 것" 항목은 그대로

## v0.1.3 (2026-12-14)

공개 전환 준비.

- `LICENSE`(MIT)를 추가했다.
- README에 라이선스와 비공식 도구 안내를 넣고, "비공개 저장소" 문구를 지웠다.
- `SKILL.md`의 동작은 바뀌지 않았다.

### 확인한 것

- 커밋·태그의 작성자 주소는 GitHub noreply 주소뿐이고, 기록과 릴리즈 본문에서 토큰·비밀번호는 발견되지 않았다.
- 설치 명령의 주소(`https://antigravity.google/cli/install.ps1`)가 응답하고 PowerShell 스크립트를 돌려준다 (실행하지 않음).

### 확인하지 못한 것

- 설치 스크립트 전체의 내용과 실행 결과
- v0.1.2의 "확인하지 못한 것" 항목은 그대로

## v0.1.2 (2026-12-14)

- 문서: README를 다시 구성하고, 설치 안내를 git clone과 릴리즈 ZIP 방식으로 바꿨다. junction은 개발자 안내로 옮겼다.
- 릴리즈에 설치용 `ask-gemini-vX.Y.Z.zip`을 첨부한다.
- `SKILL.md`의 동작은 바뀌지 않았다.

### 확인한 것

- README의 clone 명령(대상 폴더만 임시 폴더로 바꿈)으로 `ask-gemini\SKILL.md`가 생긴다.
- `git archive --prefix=ask-gemini/`로 만든 ZIP을 풀면 `ask-gemini\SKILL.md`가 된다.

### 확인하지 못한 것

- clone·ZIP으로 설치한 스킬을 Claude Code가 인식하는지 (개발 PC는 같은 위치에 junction이 있어 시험 불가)
- 다른 PC·계정, 프로젝트 단위 설치, Git Bash 명령, `/reload-skills`

## v0.1.1 (2026-12-14)

- 수정: 호출이 도구 기본 시간제한 2분에 끊겨 답을 잃던 문제. 도구 `timeout` 600000과 `--print-timeout 9m`을 지정하고, 더 긴 작업은 백그라운드로 실행한다.
- 추가: 모델(네온·카본·하이드로젠)과 에포트(low~xhigh) 선택 규칙. 목록에 없는 조합이면 멈춘다.
- 호출이 실패해도 바뀐 파일 목록과 백업 위치를 알린다.

### 확인한 것 (agy 1.5.30, Windows 11)

- `--print-timeout 5s`: `status: ERROR`, 종료 코드 3, 빈 `response` (기존 중단 조건에 해당)
- `--model gemini-4-hydrogen-low` 호출 성공

### 확인하지 못한 것

- 스킬이 자연어 요청("카본 high로")을 모델 ID로 바꾸는지, 없는 조합에서 멈추는지
- 2분을 넘는 실제 호출, 백그라운드 실행
- v0.1.0의 "확인하지 못한 것" 항목은 그대로

## v0.1.0 (2026-12-14)

첫 릴리즈.

- "제미나이로 ~해줘" 요청을 `agy -p`로 Gemini에게 맡기고 답과 파일을 받는다.
- 준비 점검(설치·로그인·모델·사용량), 실패 시 중단, 수정 요청 시 원본 백업.

### 확인한 것 (agy 1.5.29, Windows 11, 로그인 상태)

- `agy models`, `agy usage`, JSON 응답 형식, 잘못된 모델 이름의 오류(`status: ERROR`, 종료 코드 1)
- `D:` 신뢰 목록에 없는 폴더에서 파일 생성·기존 파일 수정·작은 이미지 저장
- `--add-dir`로 폴더 밖 파일 읽기, URL 읽기, 웹 검색
- PowerShell 5.1의 큰따옴표 전달
- `SKILL.md`의 호출 코드를 그대로 실행(PowerShell 7, `gemini-4-neon-medium`): 답·종료 코드·바뀐 파일 목록

### 확인하지 못한 것

- 스킬을 설치한 상태에서의 자동 호출과 전체 흐름
- 미설치·로그아웃 상태의 처리, 설치 명령
- 영상·음성, 긴 작업, 긴 요청
- 현재 폴더 밖에 쓰기, 명령 실행이 거부될 때의 `denied_actions` (기본 모드)
- 다른 PC (`settings.json`에 따라 권한 동작이 다를 수 있음)
