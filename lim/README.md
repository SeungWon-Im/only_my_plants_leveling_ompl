# lim (임승원)

"내 식물만 레벨업(OMPL)" 프로젝트의 Spring Boot 소스입니다. 최종 버전은 5단계입니다.

## 개발 과정

단계마다 커밋을 나눠서 올렸습니다. 아래 명령어로 단계별 변화를 볼 수 있습니다.

```
git log --oneline -- lim
```

| 단계 | 내용 |
|---|---|
| 1 | 기본 화면 구성 (메인, 로그인, 회원가입, 식물 등록, 식물 목록) |
| 2 | Spring Security 로그인 설정 추가 |
| 3 | 회원 DB 연동, 식물 등록·목록, 사진 업로드 |
| 4 | 농사로 Open API로 식물 정보 불러오기 |
| 5 | 센서(온도·습도) 값 수신 API 추가 |

## 주요 기능

- 회원가입, 로그인, 로그아웃
- 식물 등록(농사로 식물 정보 선택), 내 식물 목록, 사진 업로드
- 농사로 Open API로 실내정원용 식물 정보 불러오기
- 라즈베리파이 센서 값 수신 (`/api/sensor`)

## 실행 방법

1. MySQL에 `ompl` 데이터베이스와 테이블(member, plant, plant_photo, plant_api)을 준비합니다.
2. `src/main/resources/application.properties.example` 파일을 같은 폴더에 `application.properties`라는 이름으로 복사합니다.
3. 복사한 파일에서 아래 값을 본인 값으로 바꿉니다.
   - `spring.datasource.username`, `spring.datasource.password`: 본인 MySQL 계정
   - `nongsaro.api-key`: 농사로에서 신청해 발급받은 인증키
4. 이 폴더에서 실행합니다.
   - Windows: `gradlew.bat bootRun`
   - Mac/Linux: `./gradlew bootRun`
5. 브라우저에서 `http://localhost:8080`으로 접속합니다.

Java 버전은 `build.gradle`에 적힌 버전을 사용합니다.

## 주의

- 실제 `application.properties`(비밀번호, API 키가 들어 있음)는 `.gitignore`로 막아 두었습니다. 절대 올리지 마세요.
- `bin/`, `build/`, `.gradle/` 같은 자동 생성 폴더도 올리지 않습니다.
