# 내 식물만 레벨업 (OMPL)

실내정원용 식물을 등록하고, 사진을 올려 레벨업하며, 라즈베리파이 센서로 습도를 확인하는 웹사이트입니다.
동아대학교 웹프로그래밍 기말 프로젝트로 만들었습니다.

## 개발 이유

어릴 때 식물을 키우겠다고 마음먹고 물도 잘 주면서 키웠지만 작심삼일로 끝난 경험에서 시작했습니다.

- 식물마다 물주기와 습도가 달라 정보를 따로 찾아야 합니다.
- 꾸준히 돌보는 습관을 만들기 어렵습니다.
- 집 안의 실제 습도를 확인할 방법이 없습니다.

## 개발 목적

- 농사로 실내정원용 식물 정보를 가공해 내 식물에 맞는 관리 정보를 보여 줍니다.
- 사진을 올리면 레벨이 오르는 방식으로, 게임처럼 재미를 느끼며 꾸준히 식물을 돌보게 합니다.
- 라즈베리파이 센서로 잰 습도를 웹에서 확인합니다.

## 주요 기능

| 기능 | 설명 |
|---|---|
| 회원가입 · 로그인 | 비밀번호 확인과 아이디 중복 검사, 비밀번호는 BCrypt로 암호화해 저장, Spring Security 로그인 |
| 식물 등록 | 별명과 시작일을 입력하고, 식물 종류는 농사로 API 데이터에서 드롭다운으로 선택 (회원당 식물 1개) |
| 내 식물 · 레벨업 | 하루 1장 사진 업로드(한국 시간 기준), 이미지 파일만 허용, 사진 3장마다 레벨 1 상승 |
| 농사로 API | 서버 시작 시 실내정원용 식물 정보를 받아 DB에 저장 (DB가 비어 있을 때만) |
| 실시간 습도 | 라즈베리파이(DHT11)가 보낸 최신 값을 내 식물 화면에 3초마다 갱신 |

## 기술 스택

- Java 21, Spring Boot 3.5.4, Gradle
- Spring Security, Thymeleaf, JdbcTemplate
- MySQL 8
- 농사로 Open API (실내정원용 식물, XML)
- Raspberry Pi, DHT11 센서, Python

## 구조

Controller → Service → Repository 3계층 구조입니다.

```
src/main/java/com/springboot/
├─ controller/   요청 받기
├─ service/      규칙 판단, 농사로 API 호출
├─ repository/   SQL 실행 (JdbcTemplate)
├─ domain/       데이터를 담는 클래스
└─ config/       Spring Security 설정
```

데이터베이스 테이블: `member`(회원), `plant`(내 식물), `plant_photo`(식물 사진), `plant_api`(농사로 식물 정보)

## 실행 방법

1. **DB 만들기**: MySQL에서 `ompl.sql`을 실행합니다.
2. **설정 파일 만들기**: `src/main/resources/application.properties.example`을 복사해 `application.properties`를 만들고 값을 채웁니다.
   - DB 사용자 이름과 비밀번호
   - 농사로 Open API 인증키(`nongsaro.api-key`): [농사로 Open API](https://www.nongsaro.go.kr/portal/ps/psz/psza/contentMain.ps?menuId=PS00063)에서 발급받습니다.
3. **서버 실행**: `./gradlew bootRun` (Windows는 `gradlew.bat bootRun`)
4. 브라우저에서 `http://localhost:8080`에 접속해 회원가입 후 로그인합니다.

서버를 처음 켜면 콘솔에 `식물 API 데이터 저장: ○○건`이 출력됩니다. 이미 데이터가 있으면 API를 다시 부르지 않습니다.

## 라즈베리파이 센서 연결

DHT11 센서의 습도와 온도를 읽어 서버로 보냅니다.

- 센서 → 서버: `POST /api/sensor` (JSON: `humidity`, `temperature`), 로그인 없이 허용
- 서버는 최신 값 1건만 메모리에 보관하고 DB에는 저장하지 않습니다.
- 화면 → 서버: `GET /api/sensor`, 로그인 필요. 값이 없거나 5초 넘게 오래됐으면 `--`로 표시합니다.

## 팀

| 이름 | 담당 |
|---|---|
| 임승원 (팀장) | 회원가입 · 로그인 · 로그아웃(회원 DB 포함), 농사로 API 불러오기 |
| 이승환 | 식물 등록, 내 식물 리스트 |
| 박시우 | 라즈베리파이 센서 연동, 내 식물 페이지의 온도 · 습도 표시 |

## 주의

- `application.properties`에는 DB 비밀번호와 API 키가 들어 있으므로 저장소에 올리지 않습니다 (`.gitignore`에 포함).
- 업로드된 식물 사진 폴더도 저장소에 올리지 않습니다.
