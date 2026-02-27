# 1. 과거 프로젝트에 가장 안정적인 Node 16 버전 사용 (경량화 버전)
FROM node:16-slim

# 2. 컨테이너 내부 작업 디렉토리 생성
WORKDIR /app

# 3. 폴더 권한 설정: /app 폴더의 소유자를 기본 생성된 'node' 사용자로 변경
# (EACCES: permission denied 오류를 방지하는 핵심 단계)
RUN chown -R node:node /app

# 4. 이후의 모든 명령은 root가 아닌 'node' 사용자가 실행하도록 설정
USER node

# 5. 패키지 목록 파일을 먼저 복사 (소유권 유지)
COPY --chown=node:node package*.json ./

# 6. 의존성 설치: 과거 라이브러리 충돌 무시 옵션 포함
# (컨테이너 내부의 node_modules에 깨끗하게 설치됨)
RUN npm install --legacy-peer-deps

# 7. 나머지 소스 코드 전체 복사 (소유권 유지)
COPY --chown=node:node . .

# 8. 리액트 기본 포트 3000번 개방
EXPOSE 3000

# 9. 애플리케이션 시작 명령어
CMD ["npm", "start"]