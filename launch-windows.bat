@echo off
setlocal
set "URL=https://grandtheftgta.com/"
set "BROWSER="

for %%P in (
  "%ProgramFiles%\Google\Chrome\Application\chrome.exe"
  "%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe"
  "%LocalAppData%\Google\Chrome\Application\chrome.exe"
  "%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe"
  "%ProgramFiles%\Microsoft\Edge\Application\msedge.exe"
) do (
  if not defined BROWSER if exist %%P set "BROWSER=%%~P"
)

if not defined BROWSER (
  echo Chrome ou Edge nao encontrado.
  pause
  exit /b 1
)

REM Linha opcional e experimental: forca o backend Vulkan do ANGLE.
REM Pode ser instavel em alguns drivers. Para testar, tire o REM e coloque na lista abaixo:
REM   --use-angle=vulkan

start "" "%BROWSER%" ^
  --app=%URL% ^
  --user-data-dir="%TEMP%\gtgta_profile" ^
  --window-size=2560,1440 ^
  --force-device-scale-factor=1 ^
  --ignore-gpu-blocklist ^
  --enable-gpu-rasterization ^
  --enable-zero-copy ^
  --disable-extensions ^
  --disable-background-timer-throttling ^
  --disable-renderer-backgrounding ^
  --disable-backgrounding-occluded-windows
