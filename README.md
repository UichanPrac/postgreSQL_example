# PostgreSQL Example Project

이 프로젝트는 PostgreSQL을 사용한 예제 프로젝트입니다.

## 설치하기

PostgreSQL을 설치하려면 OS별로 아래 명령어를 참고하거나 [공식 다운로드 페이지](https://www.postgresql.org/download/)를 방문하세요.

### macOS
Homebrew를 사용하여 설치할 수 있습니다.
```bash
brew install postgresql
# 서비스 시작
brew services start postgresql
```

### Windows
[Windows용 설치 파일(.exe)](https://www.postgresql.org/download/windows/)을 다운로드하여 설치 프로그램을 실행하세요.

### Linux (Ubuntu/Debian)
`apt` 패키지 매니저를 사용하여 설치할 수 있습니다.
```bash
sudo apt update
sudo apt install postgresql postgresql-contrib
```

## 주요 기능

- PostgreSQL 연결 예제
- 기본 CRUD 작업
- 데이터베이스 마이그레이션 예제
