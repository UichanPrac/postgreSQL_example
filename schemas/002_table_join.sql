-- 1. 기존 테이블이 있다면 삭제 (초기화)
DROP TABLE IF EXISTS posts CASCADE;
DROP TABLE IF EXISTS users CASCADE;

-- 2. User 테이블 생성
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    role VARCHAR(20) DEFAULT 'USER' -- 예: USER, ADMIN
);

-- 3. Post 테이블 생성 (User 테이블과 1:N 관계)
CREATE TABLE posts (
    id SERIAL PRIMARY KEY,
    user_id INT REFERENCES users(id) ON DELETE CASCADE, -- 외래키 설정
    title VARCHAR(100) NOT NULL,
    content TEXT
);

-- 4. User 데이터 삽입
INSERT INTO users (name, role) VALUES 
('철수', 'ADMIN'),
('영희', 'USER'),
('민수', 'USER'),
('지수', 'USER');

-- 5. Post 데이터 삽입
-- 철수(1)가 쓴 글
INSERT INTO posts (user_id, title, content) VALUES (1, '공지사항', '내일 서버 점검이 있습니다.');
INSERT INTO posts (user_id, title, content) VALUES (1, '업데이트 안내', '새로운 기능이 추가되었습니다.');

-- 영희(2)가 쓴 글
INSERT INTO posts (user_id, title, content) VALUES (2, '안녕하세요', '가입 인사 드립니다.');

-- 민수(3)는 글을 쓰지 않음 (LEFT JOIN 실습용)

-- 지수(4)가 쓴 글
INSERT INTO posts (user_id, title, content) VALUES (4, '질문있습니다', 'SQL Join이 어렵네요.');
INSERT INTO posts (user_id, title, content) VALUES (4, '해결되었습니다', '감사합니다.');
