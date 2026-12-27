@Echo Off
Title Notepad++ System Integration
cd %systemroot%\system32
call :IsAdmin

"..\_Media\SetUserFTA.exe" fta-XNVeiwMP.cfg
Exit

:IsAdmin
Reg.exe query "HKU\S-1-5-19\Environment"
If Not %ERRORLEVEL% EQU 0 (
 Cls & Echo You must have administrator rights to continue ... 
 Pause & Exit
)
Cls
goto:eof
