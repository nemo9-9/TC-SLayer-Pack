:: Created by SLayer
@echo off
chcp 65001 >nul
for /f "delims=" %%a in ('echo prompt $E[^| cmd /q /d /k') do set "CSI=%%a"
:: Значения по умолчанию
set csi0=%CSI%0m
:: Prompt открытие - Strong wight on Strong Magenta
set csip=%CSI%39;103m%CSI%1C▶
set csinp=◀%CSI%1C
:: Translate открытие - Underlined
set csit=%CSI%4m 
set csint= %CSI%24m
:: Alert - Strong White on Red
set csia=%CSI%97;41m
set ChFlag=1

title Total Commander ™SLayer compilation
@echo %csi0% %CSI%J
@echo TC SLayer ■■■■▶
@echo %CSI%14C%csip%*%csinp%%csi0%Start installer compilation %csit%Запустить сборку инсталлятора%csint%
@echo %CSI%14C%csip%0%csinp%%csi0%No, just let me out %csit%Нет, на выход%csint%
Set /p ChFlag=Your choice %csit%Ожидаю ввод%csint% 
if %ChFlag%==0 exit /B 1
del /f /s /q "%commander_path%\*.br???" "%commander_path%\*.br?"
call "%commander_path%\_Tools\CH4TC\CH4TC.exe" /set
call "%commander_path%\_Security\AVZ\avz.exe" HiddenMode=1 script="c:\TotalCmd\_Security\AVZ\UpdateScript.txt"

@echo %CSI%1L
@echo DrWeb ■■■■■■■■▶
@echo %CSI%14C%csip%*%csinp%%csi0%Update database %csit%Обновить базы%csint%
@echo %CSI%14C%csip%0%csinp%%csi0%No, skip and go %csit%Нет, пропустить обновление%csint%
Set /p ChFlag=Your choice %csit%Ожидаю ввод%csint% 
if %ChFlag% NEQ 0 ( ( pushd "%commander_path%\_Security\DrWebPortable\prog\" && (call cmd /C "nircmd.exe" elevatecmd execmd start update.bat) && popd ) || exit /b 2 )
:: @if %ChFlag% == 1 ( ( pushd "%commander_path%\_Security\DrWebPortable\" && call Updatеr.exe && popd ) || exit /b 1 )

call "%commander_path%\_System\CCleaner\CCleaner64.exe"
start "c:\Device\InnoSetup\Compil32.exe" "d:\!Repository\Service\TC\TC-SLayer.iss" 
exit /B 0
