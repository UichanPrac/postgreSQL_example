DROP TABLE IF EXISTS users CASCADE;

CREATE TABLE users (
    id SERIAL PRIMARY KEY,             -- 고유 번호 (자동 생성)
    name VARCHAR(100) NOT NULL,        -- 이름 (필수)
    birth_date DATE,                   -- 생년월일 (YYYY-MM-DD 형식)
    address TEXT,                      -- 주소 (길이 제한 없는 텍스트)
    phone VARCHAR(20),                 -- 연락처 (추가 권장)
    created_at TIMESTAMP DEFAULT NOW() -- 데이터 생성 시점
);

-- 샘플 데이터 추가
INSERT INTO users (name, birth_date, address, phone) VALUES 
('홍길동', '1990-01-15', '서울특별시 강남구 테헤란로 123', '010-1234-5678'),
('김철수', '1985-05-20', '부산광역시 해운대구 우동 456', '010-9876-5432'),
('이영희', '1995-11-30', '경기도 수원시 영통구 삼성로 789', '010-1111-2222');