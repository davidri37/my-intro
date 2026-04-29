@echo off
chcp 65001 >nul
echo ==================================================
echo GitHub 저장소 첫 연동 및 Push 스크립트
echo ==================================================
echo.

echo 1. Git 저장소 초기화 중...
git init

echo.
echo 2. Git 초기 설정 적용 중...
REM 이메일과 이름은 Github 계정 기반으로 임의로 설정했습니다. 원하시면 나중에 변경 가능합니다.
git config user.name "davidri37"
git config user.email "davidri37@users.noreply.github.com"

echo.
echo 3. 파일 추가 (git add) 중...
git add .

echo.
echo 4. 첫 번째 커밋 생성 중...
git commit -m "Initial commit"

echo.
echo 5. 브랜치 이름을 main으로 설정...
git branch -M main

echo.
echo 6. 원격 저장소(GitHub) 연결...
REM 기존에 origin이 있을 경우를 대비해 먼저 삭제를 시도합니다.
git remote remove origin 2>nul
git remote add origin https://github.com/davidri37/my-intro.git

echo.
echo 7. GitHub로 Push 진행 중...
git push -u origin main

echo.
echo ==================================================
echo 작업이 완료되었습니다!
echo 만약 위 과정에서 [빨간색 에러 메시지]가 발생했다면, 터미널 창의 에러 메시지를 마우스로 드래그하여 복사한 뒤 저에게 알려주세요! 원인을 진단하고 해결해 드리겠습니다.
echo ==================================================
pause
