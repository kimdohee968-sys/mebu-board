@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo.
echo  사이트 업데이트를 시작합니다...
echo.
git add .
git commit -m "update content"
git push
echo.
if %errorlevel%==0 (
  echo  [완료] 1~2분 뒤 사이트를 새로고침해 보세요.
) else (
  echo  [오류] 위 메시지를 복사해서 클로드에게 보여주세요.
)
echo.
pause
