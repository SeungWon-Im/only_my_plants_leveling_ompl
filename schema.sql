-- 내 식물만 레벨업(OMPL) 데이터베이스 구조
-- 테이블 정의만 있고, 데이터(회원, 식물, 사진)는 들어 있지 않습니다.
-- 사용 방법: MySQL 8에서 이 파일 전체를 실행하세요.
--   (Workbench: File > Open SQL Script 로 열고 번개 모양 실행 버튼)
--   (명령줄: mysql -u 사용자이름 -p < schema.sql)
-- 실행하면 데이터베이스 ompl 과 테이블 4개(member, plant, plant_api, plant_photo)가 만들어집니다.
-- plant_api 테이블은 서버를 처음 실행할 때 농사로 API에서 받아온 식물 정보로 자동으로 채워집니다.

CREATE DATABASE IF NOT EXISTS `ompl`
  DEFAULT CHARACTER SET utf8mb4
  COLLATE utf8mb4_general_ci;

USE `ompl`;

-- 회원
CREATE TABLE IF NOT EXISTS `member` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `username` varchar(50) NOT NULL,                -- 로그인 아이디
  `password` varchar(100) NOT NULL,               -- BCrypt로 암호화된 비밀번호
  `nickname` varchar(50) NOT NULL,
  `role` varchar(20) NOT NULL DEFAULT 'USER',     -- 권한
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_member_username` (`username`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- 내 식물 (회원 1명당 식물 1개)
CREATE TABLE IF NOT EXISTS `plant` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `member_id` bigint NOT NULL,                    -- 주인 회원
  `nickname` varchar(50) NOT NULL,                -- 식물 별명
  `species` varchar(100) NOT NULL,                -- 식물 종류
  `description` text,                             -- 식물 특징
  `humidity` varchar(50) DEFAULT NULL,            -- 적정 습도
  `water_cycle_days` int DEFAULT NULL,            -- 물주기(일)
  `start_date` date NOT NULL,                     -- 키우기 시작한 날
  `level` int NOT NULL DEFAULT '1',               -- 레벨
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_plant_member` (`member_id`),
  CONSTRAINT `plant_ibfk_1` FOREIGN KEY (`member_id`) REFERENCES `member` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- 농사로 API에서 받아온 실내정원용 식물 정보 (식물 등록 화면의 드롭다운에 사용)
CREATE TABLE IF NOT EXISTS `plant_api` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `content_no` varchar(20) NOT NULL,              -- 농사로 식물 번호
  `name` varchar(100) NOT NULL,                   -- 식물 이름
  `humidity_min` int DEFAULT NULL,                -- 습도 최솟값
  `humidity_max` int DEFAULT NULL,                -- 습도 최댓값
  `water_cycle_days` int DEFAULT NULL,            -- 물주기(일)
  `description` text,                             -- 관리 특징
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_plant_api_content_no` (`content_no`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- 식물 사진 (식물 1개당 하루 1장)
CREATE TABLE IF NOT EXISTS `plant_photo` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `plant_id` bigint NOT NULL,
  `file_name` varchar(255) NOT NULL,              -- 저장된 파일 이름
  `taken_on` date NOT NULL,                       -- 올린 날짜
  `uploaded_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,  -- 올린 시각
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_photo_day` (`plant_id`,`taken_on`),
  CONSTRAINT `plant_photo_ibfk_1` FOREIGN KEY (`plant_id`) REFERENCES `plant` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
