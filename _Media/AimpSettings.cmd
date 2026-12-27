:: ■■■■▶ Бэкап настроек AIMP. ™SLayer ◀■■■■
@echo off
@chcp 65001 >nul
for /f "delims=" %%a in ('echo prompt $E[^| cmd /q /d /k') do set "CSI=%%a"

:: Значения по умолчанию
set dir_a_SL=d:\!Repository\MEDIA\Audio\AIMP
set "now=%DATE:~8,2%%DATE:~3,2%%DATE:~0,2%-%Time:~0,2%%Time:~3,2%"
set "now=%now: =0%"
:: Заглушка
set csi0=%CSI%0m
:: Prompt открытие - Strong wight on Strong Magenta
set csip=%CSI%97;105m%CSI%1C▶
set csinp=◀%CSI%1C
:: Translate открытие - Underlined
set csit=%CSI%4m 
set csint= %CSI%24m
:: Alert - Strong White on Red
set csia=%CSI%97;41m
set "call7z=%COMMANDER_PATH%\_Disk\PeaZip\res\bin\7z\7z.exe a -t7z -ssw -m0=LZMA2 -mmt=on -mx9 -md=64m -mfb=64 -ms=4g -mqs=on -sccUTF-8 -bb0 -bse0 -bsp2 -mtc=on -mta=on"
set SilentMode=2

title 4. AIMP settings backup ™SLayer
set csi0=%CSI%39;48;2;255;179;0m
@echo %csi0% %CSI%J
@echo %CSI%1L
@echo %CSI%3C ■■■■▶ 4. AIMP settings backup %csit%бэкап настроек%csint% ◀■■■■ 
@echo %csi0%%CSI%1L
@echo Will be saved to %csit%Сохраняю в%csint%%csip%%dir_a_SL%%csinp%%csi0%with prefix %csit%с меткой%csint%%csip%%now%%csinp%%csi0%
if %SilentMode%==0 goto start_4s

set /p dir_a=Enter path for backup settings %csit%Введите путь для сохранения настроек%csint%:%csip%ENTER%csinp%%csi0%-default %csit%по умолчанию%csint% 
if "%dir_a%" NEQ "" goto start_a
set dir_a=%dir_a_SL%

:start_a
if NOT EXIST %dir_a% (
@echo Directory %csip%%dir_a%%csinp%%csi0% aren't exist. Skipping %csit%Указанный путь не нахожу. Пропускаю%csint%
pause
goto start_5
)

:start_4s
if NOT EXIST "%APPDATA%\AIMP\*" (
@echo %csia% %CSI%J
@echo AIMP profiles aren't exist. Skipping %csit%Не нахожу настроек AIMP. Пропускаю%csint%
if %SilentMode%==0 (timeout /t 5 /nobreak >nul) else pause
goto start_5
)

del /f /q /s "%APPDATA%\AIMP\*.bak"
if %dir_a:~-1% ==\ set dir_a=%dir_a:~0,-1%
%call7z% "%dir_a%\%now%AimpSettings" "%APPDATA%\AIMP\"

:start_5
exit /B 0
