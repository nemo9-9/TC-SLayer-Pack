:: ■■■■▶ Бэкап настроек Firefox, MailBird, NetLimiter, AIMP, TC. ™SLayer ◀■■■■
@echo off
::setlocal enabledelayedexpansion
@chcp 65001 >nul
:: Получаем префикс ESC
::for /F "tokens=1,2 delims=#" %%a in ('"prompt #$H#$E# & echo on & for %%b in (1) do rem"') do set ESC=%%b
:: Получаем префикс CSI = ESC + [
for /f "delims=" %%a in ('echo prompt $E[^| cmd /q /d /k') do set "CSI=%%a"

:: Значения по умолчанию
set dir_ff_SL=D:\!Repository\Terminal\Mozilla
set lst_ff_SL=D:\!Repository\Terminal\Mozilla\FFSetSave.lst
set dir_mb_SL=D:\!Repository\Terminal\MailBird
set dir_nl_SL=D:\!Repository\Security\NetLimiter
set dir_a_SL=d:\!Repository\MEDIA\Audio\AIMP
set dir_tc_SL=D:\!Repository\Service\TC
set "lst_tc_SL=%COMMANDER_PATH%\_System\TCSetSave.lst"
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
set SilentMode=0


title 1. Firefox settings backup ™SLayer
set csi0=%CSI%39;48;2;158;130;248m
@echo %csi0% %CSI%J
@echo %CSI%1L
@echo %CSI%3C ■■■■▶ 1. Firefox settings backup %csit%бэкап настроек%csint% ◀■■■■ 
@echo %csi0%%CSI%1L
@echo Will be saved to %csit%Сохраняю в%csint%%csip%%dir_ff_SL%%csinp%%csi0%with prefix %csit%с меткой%csint%%csip%%now%%csinp%%csi0%

set /p dir_ff=Enter path for backup settings %csit%Введите путь для сохранения настроек%csint%:%csip%ENTER%csinp%%csi0%-default %csit%по умолчанию%csint%,%csip%0%csinp%%csi0%-no requests %csit%без запросов%csint% 
if "%dir_ff%" NEQ "" goto start_ff
set dir_ff=%dir_ff_SL%

:start_ff
set SilentMode=%dir_ff%
if %SilentMode%==0 (
set dir_ff=%dir_ff_SL%
set lst_ff=%lst_ff_SL%
set dir_mb=%dir_mb_SL%
set dir_nl=%dir_nl_SL%
set dir_a=%dir_a_SL%
set dir_tc=%dir_tc_SL%
set lst_tc=%lst_tc_SL%
goto start_1s
)

if NOT EXIST %dir_ff% (
@echo Directory %csip%%dir_ff%%csinp%%csi0% aren't exist. Skipping %csit%Указанный путь не нахожу. Пропускаю%csint%
pause
goto start_2
)

@echo List of files to backup %csit%По умолчанию используется список%csint%%csip%%lst_ff_SL%%csinp%%csi0%
::call :FileSelect
::set lst_ff=%sFileName%
set /p lst_ff=Enter path for Firefox files list to backup %csit%Введите другой путь для списка сохраняемых файлов%csint%%csip%ENTER%csinp%%csi0%-default %csit%оставить по-умолчанию%csint%: 
if "%lst_ff%" NEQ "" goto start_1
set lst_ff=%lst_ff_SL%

:start_1
if NOT EXIST %lst_ff% (
@echo The file %csip%%lst_ff%%csinp%%csi0% aren't exist. Skipping %csit%Указанный список не нахожу. Пропускаю%csint%
pause
goto start_2
)

:start_1s
if NOT EXIST "%APPDATA%\Mozilla\Firefox\Profiles\*.default-release" (
@echo %csia% %CSI%J
@echo Firefox profiles aren't exist. Skipping %csit%Не нахожу настроек Firefox. Пропускаю%csint%
if %SilentMode%==0 (timeout /t 5 /nobreak >nul) else pause
goto start_2
)

for /F "delims=" %%i in ('dir /AD /B "%APPDATA%\Mozilla\Firefox\Profiles\*.default-release"') do pushd "%APPDATA%\Mozilla\Firefox\Profiles\%%i"
dir /AD /B ..
if %dir_ff:~-1% ==\ set dir_ff=%dir_ff:~0,-1%
%call7z% "%dir_ff%\%now%FF-Settings" @"%lst_ff%"
popd


:start_2
title 2. MailBird settings backup ™SLayer
set csi0=%CSI%39;48;2;49;140;231m
@echo %csi0% %CSI%J
@echo %CSI%1L
@echo %CSI%3C ■■■■▶ 2. MailBird settings backup %csit%бэкап настроек%csint% ◀■■■■ 
@echo %csi0%%CSI%1L
@echo Will be saved to %csit%Сохраняю в%csint%%csip%%dir_mb_SL%%csinp%%csi0%with prefix %csit%с меткой%csint%%csip%%now%%csinp%%csi0%
if %SilentMode%==0 goto start_2s

set /p dir_mb=Enter path for backup settings %csit%Введите путь для сохранения настроек%csint%:%csip%ENTER%csinp%%csi0%-default %csit%по умолчанию%csint% 
if "%dir_mb%" NEQ "" goto start_mb
set dir_mb=%dir_mb_SL%

:start_mb
if NOT EXIST %dir_mb% (
@echo Directory %csip%%dir_mb%%csinp%%csi0% aren't exist. Skipping %csit%Указанный путь не нахожу. Пропускаю%csint%
pause
goto start_3
)

:start_2s
if NOT EXIST "%LOCALAPPDATA%\Mailbird\*" (
@echo %csia% %CSI%J
@echo Mailbird profiles aren't exist. Skipping %csit%Не нахожу настроек Mailbird. Пропускаю%csint%
if %SilentMode%==0 (timeout /t 5 /nobreak >nul) else pause
goto start_3
)

if %dir_mb:~-1% ==\ set dir_mb=%dir_mb:~0,-1%
%call7z% "%dir_mb%\%now%MailBirdSettings" "%LOCALAPPDATA%\Mailbird\"


:start_3
title 3. NetLimiter settings backup ™SLayer
set csi0=%CSI%39;48;2;139;195;74m
@echo %csi0% %CSI%J
@echo %CSI%1L
@echo %CSI%3C ■■■■▶ 3. NetLimiter settings backup %csit%бэкап настроек%csint% ◀■■■■ 
@echo %csi0%%CSI%1L
@echo Will be saved to %csit%Сохраняю в%csint%%csip%%dir_nl_SL%%csinp%%csi0%with prefix %csit%с меткой%csint%%csip%%now%%csinp%%csi0%
if %SilentMode%==0 goto start_3s

set /p dir_nl=Enter path for backup settings %csit%Введите путь для сохранения настроек%csint%:%csip%ENTER%csinp%%csi0%-default %csit%по умолчанию%csint% 
if "%dir_nl%" NEQ "" goto start_nl
set dir_nl=%dir_nl_SL%

:start_nl
if NOT EXIST %dir_nl% (
@echo Directory %csip%%dir_mb%%csinp%%csi0% aren't exist. Skipping %csit%Указанный путь не нахожу. Пропускаю%csint%
pause
goto start_4
)

:start_3s
if NOT EXIST "%ALLUSERSPROFILE%\Locktime\*" (
@echo %csia% %CSI%J
@echo NetLimiter profiles aren't exist. Skipping %csit%Не нахожу настроек NetLimiter. Пропускаю%csint%
if %SilentMode%==0 (timeout /t 5 /nobreak >nul) else pause
goto start_4
)

net stop nlsvc
if %dir_nl:~-1% ==\ set dir_nl=%dir_nl:~0,-1%
::xcopy "%ProgramData%\Locktime\NetLimiter\*" "%dir_nl%\NetLimiterBackup" /E /I /Y /R /H
xcopy "%ALLUSERSPROFILE%\Locktime\*" "%dir_nl%\NetLimiterBackup\LocktimeProgramData" /E /I /Y /R /H
xcopy "%APPDATA%\Locktime\*" "%dir_nl%\NetLimiterBackup\LocktimeUserRoaming" /E /I /Y /R /H
net start nlsvc
%call7z% "%dir_nl%\%now%NetLimiterBackup" "%dir_nl%\NetLimiterBackup\"


:start_4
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
title 5. Total Commander settings backup ™SLayer
set csi0=%CSI%39;48;2;219;215;210m
@echo %csi0% %CSI%J
@echo %CSI%1L
@echo %CSI%3C ■■■■▶ 5. Total Commander settings backup %csit%бэкап настроек%csint% ◀■■■■ 
@echo %csi0%%CSI%1L
@echo Will be saved to %csit%Сохраняю в%csint%%csip%%dir_tc_SL%%csinp%%csi0%with prefix %csit%с меткой%csint%%csip%%now%%csinp%%csi0%
if %SilentMode%==0 goto start_5s

set /p dir_tc=Enter path for backup settings %csit%Введите путь для сохранения настроек%csint%:%csip%ENTER%csinp%%csi0%-default %csit%по умолчанию%csint% 
if "%dir_tc%" NEQ "" goto start_tc
set dir_tc=%dir_tc_SL%

:start_tc
if NOT EXIST %dir_tc% (
@echo Directory %csip%%dir_tc%%csinp%%csi0% aren't exist. Skipping %csit%Указанный путь не нахожу. Пропускаю%csint%
pause
goto start_6
)

@echo List of files to backup %csit%По умолчанию используется список%csint%%csip%%lst_tc_SL%%csinp%%csi0%
::call :FileSelect
::set lst_tc=%sFileName%
set /p lst_tc=Enter path for Total Commander files list to backup %csit%Введите другой путь для списка сохраняемых файлов%csint%%csip%ENTER%csinp%%csi0%-default %csit%оставить по-умолчанию%csint%: 
if "%lst_ff%" NEQ "" goto start_5s
set lst_tc=%lst_tc_SL%

:start_5s
if NOT EXIST %lst_tc% (
@echo %csia% %CSI%J
@echo The file %csip%%lst_tc%%csinp%%csi0% aren't exist. Skipping %csit%Указанный список не нахожу. Пропускаю%csint%
if %SilentMode%==0 (timeout /t 5 /nobreak >nul) else pause
goto start_6
)

call "%COMMANDER_PATH%\_Tools\CH4TC\CH4TC.exe" /all
pushd "%COMMANDER_PATH%"
del /f /q /s "%COMMANDER_PATH%\*.br?" "%COMMANDER_PATH%\*.br???"
if %dir_tc:~-1% ==\ set dir_tc=%dir_tc:~0,-1%
%call7z% "%dir_tc%\%now%TCSettings" @"%lst_tc%"
popd

:start_6
exit /B 0


:: Выбор папки через GUI
:DirSelect
@echo off
for /f "tokens=2 delims=:" %%i in ('chcp') do (
set sPrevCP=%%i
chcp 1251 >nul
)
for /f "usebackq delims=" %%i in (
`@"%systemroot%\system32\mshta.exe" "javascript:var objShellApp = new ActiveXObject('Shell.Application');var Folder = objShellApp.BrowseForFolder(0, 'SELECT FOLDER',1, '::{20D04FE0-3AEA-1069-A2D8-08002B30309D}');try {new ActiveXObject('Scripting.FileSystemObject').GetStandardStream(1).Write(Folder.Self.Path)};catch (e){};close();" ^
1^|more`
) do set sFolderName=%%i
chcp %sPrevCP% >nul
if defined sFolderName (
echo Выбрана папка%CSI%97;105m %sFolderName% %CSI%0m && pause
) else (
::echo Папка не была выбрана && pause
set sFolderName=0
)
exit /b 0


:: Выбор файла через GUI
:FileSelect
@echo off
for /f "tokens=2 delims=:" %%i in ('chcp') do (
set sPrevCP=%%i
chcp 1251 >nul
)
for /f "usebackq delims=" %%i in (
`@"%systemroot%\system32\mshta.exe" "about:<FORM><INPUT type='file' name='qq'></FORM><script>document.forms[0].elements[0].click();var F=document.forms[0].elements[0].value;try {new ActiveXObject('Scripting.FileSystemObject').GetStandardStream(1).Write(F)};catch (e){};close();</script>" ^
1^|more`
) do set sFileName=%%i
chcp %sPrevCP% >nul
if defined sFileName (
echo Выбран файл%CSI%97;105m %sFileName% %CSI%0m && pause
) else (
::echo Файл не был выбран && pause
set sFileName=0
)
exit /b 0
