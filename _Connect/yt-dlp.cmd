:: Use link from clipboard to save video by yt-dlp (as option - through proxy) to DOWNLOADS folder
@echo off
chcp 65001 >nul
Setlocal EnableDelayedExpansion
for /f "delims=" %%a in ('echo prompt $E[^| cmd /q /d /k') do set "CSI=%%a"

set csi0=%CSI%30;107m
:: Prompt открытие - Strong wight on Strong Magenta
set csip=%CSI%30;103m%CSI%1C▶
set csinp=◀%CSI%1C
:: Translate открытие - Underlined
set csit=%CSI%4m 
set csint= %CSI%24m
:: Alert - Strong White on Red
set csia=%CSI%97;41m
:: Preset for proxy & yt-dlp path
set yt_path=c:\TotalCmd\_Connect\DownloadMaster\Application Data\
if %yt_path:~-1% ==\ set yt_path=%yt_path:~0,-1%
if NOT EXIST "%yt_path%\yt-dlp.exe" (
@echo %csi0% %CSI%J
@echo yt-dlp ■■■■■▶ %csip%%yt_path%\yt-dlp.exe%csinp%%csi0%have not found
pause
exit /b 1
)
set num=
::set proxy=socks5://83.147.217.103:1080
::set proxy=http://78.17.53.56:8080
set proxy=http://51.224.131.122:7048
::set proxy=http://104.248.83.197:80
::set proxy=http://41.33.126.136:1981
:: set proxy=http://85.8.47.211:7080
:: set proxy=socks4://13.200.35.255:80
::set proxy=socks5://89.109.241.153:1080

@echo yt-dlp ■■■■■▶
@echo %CSI%12C%csip%*%csinp%%csi0%To skip proxy
@echo %CSI%12C%csip%ENTER%csinp%%csi0%To pass through%csip%%proxy%%csinp%%csi0%
Set /p num=Your choice ▶
if "%num%"=="" (set proxy=--proxy !proxy!) else (set proxy=)

:: Get the DOWNLOADS folder path
for /F "TOKENS=2*" %%a in ('REG QUERY "HKEY_CURRENT_USER\Software\Microsoft\Windows\CurrentVersion\Explorer\Shell Folders" /V {374DE290-123F-4565-9164-39C4925E467B}') do (set DOWNLOADS=%%~b)

:: Get URL from clipboard
for /F "delims=" %%i in ('powershell Get-Clipboard') do set url=%%i
title %url%
:check
"%yt_path%\yt-dlp.exe" -F -S vext "%url%" %proxy%
if ERRORLEVEL 1 (
:: if the url is not read from the buffer - enter manually
set /p url=Enter the URL ▶
@echo %CSI%1L
goto check
)

@echo %CSI%1L
set num=
set /p num=Enter ID or%csip%ENTER%csinp%%csi0%for best available AUTO choice%csip%1080-AVC-MP4A%csinp%%csi0%▶
@echo %CSI%1L
:: if not defined num set num="bestvideo[height<=?1080][vcodec^=avc][ext=mp4]+bestaudio[acodec^=mp4a][ext=m4a]/best"
if "%num%"=="" (title AUTO @ %url% && set num=-S "+res:1080,+codec:AVC,vcodec:h265,vcodec:h264,br,fps,+acodec:mp4a") else (title %num% @ %url% && set num=-f !num!)
"%yt_path%\yt-dlp.exe" --add-metadata -P %DOWNLOADS% -o "%%(uploader).50s - %%(title).100s.%%(ext)s" --no-part %num% "%url%" %proxy% --extractor-args youtube:player_skip=webpage
if ERRORLEVEL 1 (goto check)
endlocal
color E0
timeout /t 2 /nobreak >nul
exit /B 0
