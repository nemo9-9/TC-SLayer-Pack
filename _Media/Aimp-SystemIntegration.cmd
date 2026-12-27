@Echo Off
Title Aimp System Integration
cd %systemroot%\system32
call :IsAdmin

REM ; Выдернуто с мониторинга Total Uninstall
Reg.exe add "HKLM\SOFTWARE\Classes\*\shellex\ContextMenuHandlers\AIMP" /ve /t REG_SZ /d "{1F77B17B-F531-44DB-ACA4-76ABB5010A28}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.AAC" /ve /t REG_SZ /d "AIMP.AssocFile.AAC" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.AAC" /v "AIMP.Backup" /t REG_SZ /d "" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.ac3" /ve /t REG_SZ /d "AIMP.AssocFile.AC3" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.ac3" /v "AIMP.Backup" /t REG_SZ /d "" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.acs2" /ve /t REG_SZ /d "AIMP.AssocFile.ACS2" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.acs2" /v "AIMP.Backup" /t REG_SZ /d "" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.acs3" /ve /t REG_SZ /d "AIMP.AssocFile.ACS3" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.acs3" /v "AIMP.Backup" /t REG_SZ /d "" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.acs4" /ve /t REG_SZ /d "AIMP.AssocFile.ACS4" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.acs4" /v "AIMP.Backup" /t REG_SZ /d "" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.acs5" /ve /t REG_SZ /d "AIMP.AssocFile.ACS5" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.acs5" /v "AIMP.Backup" /t REG_SZ /d "" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.aif" /ve /t REG_SZ /d "AIMP.AssocFile.AIF" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.aif" /v "AIMP.Backup" /t REG_SZ /d "" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.aifc" /ve /t REG_SZ /d "AIMP.AssocFile.AIFC" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.aifc" /v "AIMP.Backup" /t REG_SZ /d "" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.aiff" /ve /t REG_SZ /d "AIMP.AssocFile.AIFF" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.aiff" /v "AIMP.Backup" /t REG_SZ /d "" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.aimppack" /ve /t REG_SZ /d "AIMP.AssocFile.AIMPPACK" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.aimppack" /v "AIMP.Backup" /t REG_SZ /d "" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.aimppl" /ve /t REG_SZ /d "AIMP.AssocFile.AIMPPL" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.aimppl" /v "AIMP.Backup" /t REG_SZ /d "" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.aimppl4" /ve /t REG_SZ /d "AIMP.AssocFile.AIMPPL4" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.aimppl4" /v "AIMP.Backup" /t REG_SZ /d "" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.ape" /ve /t REG_SZ /d "AIMP.AssocFile.APE" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.ape" /v "AIMP.Backup" /t REG_SZ /d "" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.asx" /ve /t REG_SZ /d "AIMP.AssocFile.ASX" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.asx" /v "AIMP.Backup" /t REG_SZ /d "" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.cda" /ve /t REG_SZ /d "AIMP.AssocFile.CDA" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.cda" /v "AIMP.Backup" /t REG_SZ /d "" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.cue" /ve /t REG_SZ /d "AIMP.AssocFile.CUE" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.cue" /v "AIMP.Backup" /t REG_SZ /d "" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.dff" /ve /t REG_SZ /d "AIMP.AssocFile.DFF" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.dff" /v "AIMP.Backup" /t REG_SZ /d "" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.dsf" /ve /t REG_SZ /d "AIMP.AssocFile.DSF" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.dsf" /v "AIMP.Backup" /t REG_SZ /d "" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.fla" /ve /t REG_SZ /d "AIMP.AssocFile.FLA" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.fla" /v "AIMP.Backup" /t REG_SZ /d "" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.flac" /ve /t REG_SZ /d "AIMP.AssocFile.FLAC" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.flac" /v "AIMP.Backup" /t REG_SZ /d "" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.it" /ve /t REG_SZ /d "AIMP.AssocFile.IT" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.it" /v "AIMP.Backup" /t REG_SZ /d "" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.kar" /ve /t REG_SZ /d "AIMP.AssocFile.KAR" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.kar" /v "AIMP.Backup" /t REG_SZ /d "" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.m3u" /ve /t REG_SZ /d "AIMP.AssocFile.M3U" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.m3u" /v "AIMP.Backup" /t REG_SZ /d "" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.m3u8" /ve /t REG_SZ /d "AIMP.AssocFile.M3U8" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.m3u8" /v "AIMP.Backup" /t REG_SZ /d "" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.m4a" /ve /t REG_SZ /d "AIMP.AssocFile.M4A" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.m4a" /v "AIMP.Backup" /t REG_SZ /d "" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.m4b" /ve /t REG_SZ /d "AIMP.AssocFile.M4B" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.m4b" /v "AIMP.Backup" /t REG_SZ /d "" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.m4r" /ve /t REG_SZ /d "AIMP.AssocFile.M4R" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.m4r" /v "AIMP.Backup" /t REG_SZ /d "" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.mac" /ve /t REG_SZ /d "AIMP.AssocFile.MAC" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.mac" /v "AIMP.Backup" /t REG_SZ /d "" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.mid" /ve /t REG_SZ /d "AIMP.AssocFile.MID" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.mid" /v "AIMP.Backup" /t REG_SZ /d "" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.midi" /ve /t REG_SZ /d "AIMP.AssocFile.MIDI" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.midi" /v "AIMP.Backup" /t REG_SZ /d "" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.mka" /ve /t REG_SZ /d "AIMP.AssocFile.MKA" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.mka" /v "AIMP.Backup" /t REG_SZ /d "" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.mo3" /ve /t REG_SZ /d "AIMP.AssocFile.MO3" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.mo3" /v "AIMP.Backup" /t REG_SZ /d "" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.MOD" /ve /t REG_SZ /d "AIMP.AssocFile.MOD" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.MOD" /v "AIMP.Backup" /t REG_SZ /d "" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.mp+" /ve /t REG_SZ /d "AIMP.AssocFile.MP+" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.mp+" /v "AIMP.Backup" /t REG_SZ /d "" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.mp1" /ve /t REG_SZ /d "AIMP.AssocFile.MP1" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.mp1" /v "AIMP.Backup" /t REG_SZ /d "" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.mp2" /ve /t REG_SZ /d "AIMP.AssocFile.MP2" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.mp2" /v "AIMP.Backup" /t REG_SZ /d "" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.mp3" /ve /t REG_SZ /d "AIMP.AssocFile.MP3" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.mp3" /v "AIMP.Backup" /t REG_SZ /d "" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.mpc" /ve /t REG_SZ /d "AIMP.AssocFile.MPC" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.mpc" /v "AIMP.Backup" /t REG_SZ /d "" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.mpga" /ve /t REG_SZ /d "AIMP.AssocFile.MPGA" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.mpga" /v "AIMP.Backup" /t REG_SZ /d "" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.mtm" /ve /t REG_SZ /d "AIMP.AssocFile.MTM" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.mtm" /v "AIMP.Backup" /t REG_SZ /d "" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.ofr" /ve /t REG_SZ /d "AIMP.AssocFile.OFR" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.ofr" /v "AIMP.Backup" /t REG_SZ /d "" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.ofs" /ve /t REG_SZ /d "AIMP.AssocFile.OFS" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.ofs" /v "AIMP.Backup" /t REG_SZ /d "" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.oga" /ve /t REG_SZ /d "AIMP.AssocFile.OGA" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.oga" /v "AIMP.Backup" /t REG_SZ /d "" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.ogg" /ve /t REG_SZ /d "AIMP.AssocFile.OGG" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.ogg" /v "AIMP.Backup" /t REG_SZ /d "" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.opus" /ve /t REG_SZ /d "AIMP.AssocFile.OPUS" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.opus" /v "AIMP.Backup" /t REG_SZ /d "" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.pls" /ve /t REG_SZ /d "AIMP.AssocFile.PLS" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.pls" /v "AIMP.Backup" /t REG_SZ /d "" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.rmi" /ve /t REG_SZ /d "AIMP.AssocFile.RMI" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.rmi" /v "AIMP.Backup" /t REG_SZ /d "" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.s3m" /ve /t REG_SZ /d "AIMP.AssocFile.S3M" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.s3m" /v "AIMP.Backup" /t REG_SZ /d "" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.spx" /ve /t REG_SZ /d "AIMP.AssocFile.SPX" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.spx" /v "AIMP.Backup" /t REG_SZ /d "" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.tak" /ve /t REG_SZ /d "AIMP.AssocFile.TAK" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.tak" /v "AIMP.Backup" /t REG_SZ /d "" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.tta" /ve /t REG_SZ /d "AIMP.AssocFile.TTA" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.tta" /v "AIMP.Backup" /t REG_SZ /d "" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.umx" /ve /t REG_SZ /d "AIMP.AssocFile.UMX" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.umx" /v "AIMP.Backup" /t REG_SZ /d "" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.w64" /ve /t REG_SZ /d "AIMP.AssocFile.W64" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.w64" /v "AIMP.Backup" /t REG_SZ /d "" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.wav" /ve /t REG_SZ /d "AIMP.AssocFile.WAV" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.wav" /v "AIMP.Backup" /t REG_SZ /d "" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.wax" /ve /t REG_SZ /d "AIMP.AssocFile.WAX" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.wax" /v "AIMP.Backup" /t REG_SZ /d "" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.wma" /ve /t REG_SZ /d "AIMP.AssocFile.WMA" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.wma" /v "AIMP.Backup" /t REG_SZ /d "" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.wv" /ve /t REG_SZ /d "AIMP.AssocFile.WV" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.wv" /v "AIMP.Backup" /t REG_SZ /d "" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.xm" /ve /t REG_SZ /d "AIMP.AssocFile.XM" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.xm" /v "AIMP.Backup" /t REG_SZ /d "" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.xspf" /ve /t REG_SZ /d "AIMP.AssocFile.XSPF" /f
Reg.exe add "HKLM\SOFTWARE\Classes\.xspf" /v "AIMP.Backup" /t REG_SZ /d "" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.AAC" /ve /t REG_SZ /d "AIMP: Advanced Audio Codec" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.AAC\CLSID" /ve /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.AAC\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\Icons\Cascade.dll,16" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.AAC\shell\open" /ve /t REG_SZ /d "&Открыть в AIMP" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.AAC\shell\open" /v "MultiSelectModel" /t REG_SZ /d "Player" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.AAC\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\AIMP\AIMP.exe\" \"%%1\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.AAC\shell\open\DropTarget" /v "CLSID" /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.AC3" /ve /t REG_SZ /d "AIMP: Dolby Digital AC-3" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.AC3\CLSID" /ve /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.AC3\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\Icons\Cascade.dll,6" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.AC3\shell\open" /ve /t REG_SZ /d "&Открыть в AIMP" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.AC3\shell\open" /v "MultiSelectModel" /t REG_SZ /d "Player" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.AC3\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\AIMP\AIMP.exe\" \"%%1\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.AC3\shell\open\DropTarget" /v "CLSID" /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.ACS2" /ve /t REG_SZ /d "AIMP: Skin Package v2" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.ACS2\CLSID" /ve /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.ACS2\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\Icons\Cascade.dll,10" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.ACS2\shell\open" /ve /t REG_SZ /d "&Открыть в AIMP" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.ACS2\shell\open" /v "MultiSelectModel" /t REG_SZ /d "Player" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.ACS2\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\AIMP\AIMP.exe\" \"%%1\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.ACS2\shell\open\DropTarget" /v "CLSID" /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.ACS3" /ve /t REG_SZ /d "AIMP: Skin Package v3" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.ACS3\CLSID" /ve /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.ACS3\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\Icons\Cascade.dll,10" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.ACS3\shell\open" /ve /t REG_SZ /d "&Открыть в AIMP" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.ACS3\shell\open" /v "MultiSelectModel" /t REG_SZ /d "Player" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.ACS3\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\AIMP\AIMP.exe\" \"%%1\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.ACS3\shell\open\DropTarget" /v "CLSID" /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.ACS4" /ve /t REG_SZ /d "AIMP: Skin Package v4" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.ACS4\CLSID" /ve /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.ACS4\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\Icons\Cascade.dll,10" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.ACS4\shell\open" /ve /t REG_SZ /d "&Открыть в AIMP" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.ACS4\shell\open" /v "MultiSelectModel" /t REG_SZ /d "Player" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.ACS4\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\AIMP\AIMP.exe\" \"%%1\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.ACS4\shell\open\DropTarget" /v "CLSID" /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.ACS5" /ve /t REG_SZ /d "AIMP: Skin Package v5" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.ACS5\CLSID" /ve /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.ACS5\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\Icons\Cascade.dll,10" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.ACS5\shell\open" /ve /t REG_SZ /d "&Открыть в AIMP" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.ACS5\shell\open" /v "MultiSelectModel" /t REG_SZ /d "Player" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.ACS5\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\AIMP\AIMP.exe\" \"%%1\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.ACS5\shell\open\DropTarget" /v "CLSID" /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.AIF" /ve /t REG_SZ /d "AIMP: Audio Interchange File Format" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.AIF\CLSID" /ve /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.AIF\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\Icons\Cascade.dll,17" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.AIF\shell\open" /ve /t REG_SZ /d "&Открыть в AIMP" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.AIF\shell\open" /v "MultiSelectModel" /t REG_SZ /d "Player" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.AIF\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\AIMP\AIMP.exe\" \"%%1\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.AIF\shell\open\DropTarget" /v "CLSID" /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.AIFC" /ve /t REG_SZ /d "AIMP: Audio Interchange File Format (Compressed)" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.AIFC\CLSID" /ve /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.AIFC\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\Icons\Cascade.dll,17" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.AIFC\shell\open" /ve /t REG_SZ /d "&Открыть в AIMP" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.AIFC\shell\open" /v "MultiSelectModel" /t REG_SZ /d "Player" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.AIFC\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\AIMP\AIMP.exe\" \"%%1\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.AIFC\shell\open\DropTarget" /v "CLSID" /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.AIFF" /ve /t REG_SZ /d "AIMP: Audio Interchange File Format" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.AIFF\CLSID" /ve /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.AIFF\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\Icons\Cascade.dll,17" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.AIFF\shell\open" /ve /t REG_SZ /d "&Открыть в AIMP" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.AIFF\shell\open" /v "MultiSelectModel" /t REG_SZ /d "Player" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.AIFF\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\AIMP\AIMP.exe\" \"%%1\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.AIFF\shell\open\DropTarget" /v "CLSID" /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.AIMPPACK" /ve /t REG_SZ /d "AIMP: AIMP Addons Package" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.AIMPPACK\CLSID" /ve /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.AIMPPACK\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\Icons\Cascade.dll,13" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.AIMPPACK\shell\open" /ve /t REG_SZ /d "&Открыть в AIMP" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.AIMPPACK\shell\open" /v "MultiSelectModel" /t REG_SZ /d "Player" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.AIMPPACK\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\AIMP\AIMP.exe\" \"%%1\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.AIMPPACK\shell\open\DropTarget" /v "CLSID" /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.AIMPPL" /ve /t REG_SZ /d "AIMP: AIMP3 Playlist" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.AIMPPL\CLSID" /ve /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.AIMPPL\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\Icons\Cascade.dll,9" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.AIMPPL\shell\open" /ve /t REG_SZ /d "&Открыть в AIMP" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.AIMPPL\shell\open" /v "MultiSelectModel" /t REG_SZ /d "Player" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.AIMPPL\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\AIMP\AIMP.exe\" \"%%1\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.AIMPPL\shell\open\DropTarget" /v "CLSID" /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.AIMPPL4" /ve /t REG_SZ /d "AIMP: AIMP4 Playlist File" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.AIMPPL4\CLSID" /ve /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.AIMPPL4\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\Icons\Cascade.dll,9" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.AIMPPL4\shell\open" /ve /t REG_SZ /d "&Открыть в AIMP" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.AIMPPL4\shell\open" /v "MultiSelectModel" /t REG_SZ /d "Player" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.AIMPPL4\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\AIMP\AIMP.exe\" \"%%1\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.AIMPPL4\shell\open\DropTarget" /v "CLSID" /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.APE" /ve /t REG_SZ /d "AIMP: Monkey's Audio" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.APE\CLSID" /ve /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.APE\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\Icons\Cascade.dll,0" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.APE\shell\open" /ve /t REG_SZ /d "&Открыть в AIMP" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.APE\shell\open" /v "MultiSelectModel" /t REG_SZ /d "Player" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.APE\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\AIMP\AIMP.exe\" \"%%1\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.APE\shell\open\DropTarget" /v "CLSID" /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.ASX" /ve /t REG_SZ /d "AIMP: Advanced Streaming Index" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.ASX\CLSID" /ve /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.ASX\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\Icons\Cascade.dll,9" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.ASX\shell\open" /ve /t REG_SZ /d "&Открыть в AIMP" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.ASX\shell\open" /v "MultiSelectModel" /t REG_SZ /d "Player" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.ASX\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\AIMP\AIMP.exe\" \"%%1\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.ASX\shell\open\DropTarget" /v "CLSID" /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.CDA" /ve /t REG_SZ /d "AIMP: Compact Disk Digital Audio" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.CDA\CLSID" /ve /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.CDA\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\Icons\Cascade.dll,6" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.CDA\shell\open" /ve /t REG_SZ /d "&Открыть в AIMP" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.CDA\shell\open" /v "MultiSelectModel" /t REG_SZ /d "Player" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.CDA\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\AIMP\AIMP.exe\" \"%%1\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.CDA\shell\open\DropTarget" /v "CLSID" /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.CUE" /ve /t REG_SZ /d "AIMP: CUE Sheet" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.CUE\CLSID" /ve /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.CUE\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\Icons\Cascade.dll,14" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.CUE\shell\open" /ve /t REG_SZ /d "&Открыть в AIMP" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.CUE\shell\open" /v "MultiSelectModel" /t REG_SZ /d "Player" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.CUE\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\AIMP\AIMP.exe\" \"%%1\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.CUE\shell\open\DropTarget" /v "CLSID" /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.DFF" /ve /t REG_SZ /d "AIMP: Direct Stream Digital" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.DFF\CLSID" /ve /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.DFF\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\Icons\Cascade.dll,19" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.DFF\shell\open" /ve /t REG_SZ /d "&Открыть в AIMP" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.DFF\shell\open" /v "MultiSelectModel" /t REG_SZ /d "Player" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.DFF\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\AIMP\AIMP.exe\" \"%%1\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.DFF\shell\open\DropTarget" /v "CLSID" /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.DSF" /ve /t REG_SZ /d "AIMP: Direct Stream Digital" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.DSF\CLSID" /ve /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.DSF\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\Icons\Cascade.dll,19" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.DSF\shell\open" /ve /t REG_SZ /d "&Открыть в AIMP" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.DSF\shell\open" /v "MultiSelectModel" /t REG_SZ /d "Player" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.DSF\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\AIMP\AIMP.exe\" \"%%1\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.DSF\shell\open\DropTarget" /v "CLSID" /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.FLA" /ve /t REG_SZ /d "AIMP: Free Lossless Audio" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.FLA\CLSID" /ve /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.FLA\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\Icons\Cascade.dll,1" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.FLA\shell\open" /ve /t REG_SZ /d "&Открыть в AIMP" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.FLA\shell\open" /v "MultiSelectModel" /t REG_SZ /d "Player" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.FLA\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\AIMP\AIMP.exe\" \"%%1\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.FLA\shell\open\DropTarget" /v "CLSID" /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.FLAC" /ve /t REG_SZ /d "AIMP: Free Lossless Audio" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.FLAC\CLSID" /ve /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.FLAC\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\Icons\Cascade.dll,1" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.FLAC\shell\open" /ve /t REG_SZ /d "&Открыть в AIMP" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.FLAC\shell\open" /v "MultiSelectModel" /t REG_SZ /d "Player" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.FLAC\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\AIMP\AIMP.exe\" \"%%1\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.FLAC\shell\open\DropTarget" /v "CLSID" /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.IT" /ve /t REG_SZ /d "AIMP: Impulse Tracker Module" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.IT\CLSID" /ve /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.IT\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\Icons\Cascade.dll,4" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.IT\shell\open" /ve /t REG_SZ /d "&Открыть в AIMP" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.IT\shell\open" /v "MultiSelectModel" /t REG_SZ /d "Player" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.IT\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\AIMP\AIMP.exe\" \"%%1\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.IT\shell\open\DropTarget" /v "CLSID" /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.KAR" /ve /t REG_SZ /d "AIMP: MIDI Audio" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.KAR\CLSID" /ve /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.KAR\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\Icons\Cascade.dll,3" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.KAR\shell\open" /ve /t REG_SZ /d "&Открыть в AIMP" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.KAR\shell\open" /v "MultiSelectModel" /t REG_SZ /d "Player" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.KAR\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\AIMP\AIMP.exe\" \"%%1\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.KAR\shell\open\DropTarget" /v "CLSID" /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.M3U" /ve /t REG_SZ /d "AIMP: M3U Playlist" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.M3U\CLSID" /ve /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.M3U\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\Icons\Cascade.dll,15" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.M3U\shell\open" /ve /t REG_SZ /d "&Открыть в AIMP" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.M3U\shell\open" /v "MultiSelectModel" /t REG_SZ /d "Player" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.M3U\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\AIMP\AIMP.exe\" \"%%1\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.M3U\shell\open\DropTarget" /v "CLSID" /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.M3U8" /ve /t REG_SZ /d "AIMP: M3U8 Playlist" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.M3U8\CLSID" /ve /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.M3U8\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\Icons\Cascade.dll,15" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.M3U8\shell\open" /ve /t REG_SZ /d "&Открыть в AIMP" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.M3U8\shell\open" /v "MultiSelectModel" /t REG_SZ /d "Player" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.M3U8\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\AIMP\AIMP.exe\" \"%%1\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.M3U8\shell\open\DropTarget" /v "CLSID" /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.M4A" /ve /t REG_SZ /d "AIMP: MPEG-4 Audio" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.M4A\CLSID" /ve /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.M4A\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\Icons\Cascade.dll,2" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.M4A\shell\open" /ve /t REG_SZ /d "&Открыть в AIMP" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.M4A\shell\open" /v "MultiSelectModel" /t REG_SZ /d "Player" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.M4A\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\AIMP\AIMP.exe\" \"%%1\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.M4A\shell\open\DropTarget" /v "CLSID" /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.M4B" /ve /t REG_SZ /d "AIMP: MPEG-4 Audio Book" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.M4B\CLSID" /ve /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.M4B\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\Icons\Cascade.dll,2" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.M4B\shell\open" /ve /t REG_SZ /d "&Открыть в AIMP" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.M4B\shell\open" /v "MultiSelectModel" /t REG_SZ /d "Player" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.M4B\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\AIMP\AIMP.exe\" \"%%1\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.M4B\shell\open\DropTarget" /v "CLSID" /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.M4R" /ve /t REG_SZ /d "AIMP: MPEG-4 Record" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.M4R\CLSID" /ve /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.M4R\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\Icons\Cascade.dll,2" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.M4R\shell\open" /ve /t REG_SZ /d "&Открыть в AIMP" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.M4R\shell\open" /v "MultiSelectModel" /t REG_SZ /d "Player" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.M4R\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\AIMP\AIMP.exe\" \"%%1\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.M4R\shell\open\DropTarget" /v "CLSID" /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MAC" /ve /t REG_SZ /d "AIMP: Monkey's Audio" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MAC\CLSID" /ve /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MAC\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\Icons\Cascade.dll,0" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MAC\shell\open" /ve /t REG_SZ /d "&Открыть в AIMP" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MAC\shell\open" /v "MultiSelectModel" /t REG_SZ /d "Player" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MAC\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\AIMP\AIMP.exe\" \"%%1\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MAC\shell\open\DropTarget" /v "CLSID" /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MID" /ve /t REG_SZ /d "AIMP: MIDI Audio" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MID\CLSID" /ve /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MID\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\Icons\Cascade.dll,3" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MID\shell\open" /ve /t REG_SZ /d "&Открыть в AIMP" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MID\shell\open" /v "MultiSelectModel" /t REG_SZ /d "Player" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MID\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\AIMP\AIMP.exe\" \"%%1\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MID\shell\open\DropTarget" /v "CLSID" /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MIDI" /ve /t REG_SZ /d "AIMP: MIDI Audio" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MIDI\CLSID" /ve /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MIDI\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\Icons\Cascade.dll,3" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MIDI\shell\open" /ve /t REG_SZ /d "&Открыть в AIMP" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MIDI\shell\open" /v "MultiSelectModel" /t REG_SZ /d "Player" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MIDI\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\AIMP\AIMP.exe\" \"%%1\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MIDI\shell\open\DropTarget" /v "CLSID" /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MKA" /ve /t REG_SZ /d "AIMP: Matroska Audio" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MKA\CLSID" /ve /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MKA\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\Icons\Cascade.dll,6" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MKA\shell\open" /ve /t REG_SZ /d "&Открыть в AIMP" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MKA\shell\open" /v "MultiSelectModel" /t REG_SZ /d "Player" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MKA\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\AIMP\AIMP.exe\" \"%%1\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MKA\shell\open\DropTarget" /v "CLSID" /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MO3" /ve /t REG_SZ /d "AIMP: Compressed Tracker Module" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MO3\CLSID" /ve /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MO3\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\Icons\Cascade.dll,4" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MO3\shell\open" /ve /t REG_SZ /d "&Открыть в AIMP" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MO3\shell\open" /v "MultiSelectModel" /t REG_SZ /d "Player" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MO3\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\AIMP\AIMP.exe\" \"%%1\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MO3\shell\open\DropTarget" /v "CLSID" /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MOD" /ve /t REG_SZ /d "AIMP: Tracker Module" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MOD\CLSID" /ve /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MOD\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\Icons\Cascade.dll,4" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MOD\shell\open" /ve /t REG_SZ /d "&Открыть в AIMP" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MOD\shell\open" /v "MultiSelectModel" /t REG_SZ /d "Player" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MOD\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\AIMP\AIMP.exe\" \"%%1\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MOD\shell\open\DropTarget" /v "CLSID" /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MP+" /ve /t REG_SZ /d "AIMP: MusePack Audio" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MP+\CLSID" /ve /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MP+\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\Icons\Cascade.dll,18" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MP+\shell\open" /ve /t REG_SZ /d "&Открыть в AIMP" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MP+\shell\open" /v "MultiSelectModel" /t REG_SZ /d "Player" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MP+\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\AIMP\AIMP.exe\" \"%%1\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MP+\shell\open\DropTarget" /v "CLSID" /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MP1" /ve /t REG_SZ /d "AIMP: MPEG Layer 1" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MP1\CLSID" /ve /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MP1\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\Icons\Cascade.dll,5" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MP1\shell\open" /ve /t REG_SZ /d "&Открыть в AIMP" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MP1\shell\open" /v "MultiSelectModel" /t REG_SZ /d "Player" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MP1\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\AIMP\AIMP.exe\" \"%%1\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MP1\shell\open\DropTarget" /v "CLSID" /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MP2" /ve /t REG_SZ /d "AIMP: MPEG Layer 2" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MP2\CLSID" /ve /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MP2\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\Icons\Cascade.dll,5" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MP2\shell\open" /ve /t REG_SZ /d "&Открыть в AIMP" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MP2\shell\open" /v "MultiSelectModel" /t REG_SZ /d "Player" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MP2\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\AIMP\AIMP.exe\" \"%%1\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MP2\shell\open\DropTarget" /v "CLSID" /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MP3" /ve /t REG_SZ /d "AIMP: MPEG Layer 3" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MP3\CLSID" /ve /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MP3\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\Icons\Cascade.dll,5" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MP3\shell\open" /ve /t REG_SZ /d "&Открыть в AIMP" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MP3\shell\open" /v "MultiSelectModel" /t REG_SZ /d "Player" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MP3\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\AIMP\AIMP.exe\" \"%%1\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MP3\shell\open\DropTarget" /v "CLSID" /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MPC" /ve /t REG_SZ /d "AIMP: MusePack Audio" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MPC\CLSID" /ve /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MPC\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\Icons\Cascade.dll,18" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MPC\shell\open" /ve /t REG_SZ /d "&Открыть в AIMP" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MPC\shell\open" /v "MultiSelectModel" /t REG_SZ /d "Player" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MPC\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\AIMP\AIMP.exe\" \"%%1\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MPC\shell\open\DropTarget" /v "CLSID" /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MPGA" /ve /t REG_SZ /d "AIMP: MPEG Layer 3" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MPGA\CLSID" /ve /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MPGA\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\Icons\Cascade.dll,5" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MPGA\shell\open" /ve /t REG_SZ /d "&Открыть в AIMP" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MPGA\shell\open" /v "MultiSelectModel" /t REG_SZ /d "Player" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MPGA\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\AIMP\AIMP.exe\" \"%%1\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MPGA\shell\open\DropTarget" /v "CLSID" /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MTM" /ve /t REG_SZ /d "AIMP: Tracker Module" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MTM\CLSID" /ve /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MTM\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\Icons\Cascade.dll,4" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MTM\shell\open" /ve /t REG_SZ /d "&Открыть в AIMP" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MTM\shell\open" /v "MultiSelectModel" /t REG_SZ /d "Player" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MTM\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\AIMP\AIMP.exe\" \"%%1\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.MTM\shell\open\DropTarget" /v "CLSID" /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.OFR" /ve /t REG_SZ /d "AIMP: OptimFROG" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.OFR\CLSID" /ve /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.OFR\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\Icons\Cascade.dll,6" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.OFR\shell\open" /ve /t REG_SZ /d "&Открыть в AIMP" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.OFR\shell\open" /v "MultiSelectModel" /t REG_SZ /d "Player" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.OFR\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\AIMP\AIMP.exe\" \"%%1\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.OFR\shell\open\DropTarget" /v "CLSID" /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.OFS" /ve /t REG_SZ /d "AIMP: OptimFROG" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.OFS\CLSID" /ve /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.OFS\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\Icons\Cascade.dll,6" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.OFS\shell\open" /ve /t REG_SZ /d "&Открыть в AIMP" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.OFS\shell\open" /v "MultiSelectModel" /t REG_SZ /d "Player" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.OFS\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\AIMP\AIMP.exe\" \"%%1\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.OFS\shell\open\DropTarget" /v "CLSID" /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.OGA" /ve /t REG_SZ /d "AIMP: Ogg Vorbis Audio" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.OGA\CLSID" /ve /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.OGA\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\Icons\Cascade.dll,7" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.OGA\shell\open" /ve /t REG_SZ /d "&Открыть в AIMP" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.OGA\shell\open" /v "MultiSelectModel" /t REG_SZ /d "Player" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.OGA\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\AIMP\AIMP.exe\" \"%%1\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.OGA\shell\open\DropTarget" /v "CLSID" /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.OGG" /ve /t REG_SZ /d "AIMP: Ogg Vorbis Audio" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.OGG\CLSID" /ve /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.OGG\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\Icons\Cascade.dll,7" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.OGG\shell\open" /ve /t REG_SZ /d "&Открыть в AIMP" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.OGG\shell\open" /v "MultiSelectModel" /t REG_SZ /d "Player" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.OGG\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\AIMP\AIMP.exe\" \"%%1\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.OGG\shell\open\DropTarget" /v "CLSID" /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.OPUS" /ve /t REG_SZ /d "AIMP: Opus Audio" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.OPUS\CLSID" /ve /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.OPUS\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\Icons\Cascade.dll,8" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.OPUS\shell\open" /ve /t REG_SZ /d "&Открыть в AIMP" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.OPUS\shell\open" /v "MultiSelectModel" /t REG_SZ /d "Player" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.OPUS\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\AIMP\AIMP.exe\" \"%%1\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.OPUS\shell\open\DropTarget" /v "CLSID" /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.PLS" /ve /t REG_SZ /d "AIMP: PLS Playlist" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.PLS\CLSID" /ve /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.PLS\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\Icons\Cascade.dll,9" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.PLS\shell\open" /ve /t REG_SZ /d "&Открыть в AIMP" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.PLS\shell\open" /v "MultiSelectModel" /t REG_SZ /d "Player" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.PLS\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\AIMP\AIMP.exe\" \"%%1\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.PLS\shell\open\DropTarget" /v "CLSID" /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.RMI" /ve /t REG_SZ /d "AIMP: MIDI Audio" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.RMI\CLSID" /ve /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.RMI\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\Icons\Cascade.dll,3" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.RMI\shell\open" /ve /t REG_SZ /d "&Открыть в AIMP" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.RMI\shell\open" /v "MultiSelectModel" /t REG_SZ /d "Player" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.RMI\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\AIMP\AIMP.exe\" \"%%1\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.RMI\shell\open\DropTarget" /v "CLSID" /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.S3M" /ve /t REG_SZ /d "AIMP: Scream Tracker 3 Module" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.S3M\CLSID" /ve /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.S3M\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\Icons\Cascade.dll,4" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.S3M\shell\open" /ve /t REG_SZ /d "&Открыть в AIMP" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.S3M\shell\open" /v "MultiSelectModel" /t REG_SZ /d "Player" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.S3M\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\AIMP\AIMP.exe\" \"%%1\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.S3M\shell\open\DropTarget" /v "CLSID" /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.SPX" /ve /t REG_SZ /d "AIMP: Speex" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.SPX\CLSID" /ve /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.SPX\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\Icons\Cascade.dll,6" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.SPX\shell\open" /ve /t REG_SZ /d "&Открыть в AIMP" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.SPX\shell\open" /v "MultiSelectModel" /t REG_SZ /d "Player" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.SPX\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\AIMP\AIMP.exe\" \"%%1\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.SPX\shell\open\DropTarget" /v "CLSID" /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.TAK" /ve /t REG_SZ /d "AIMP: Tom's lossless Audio Kompressor" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.TAK\CLSID" /ve /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.TAK\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\Icons\Cascade.dll,6" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.TAK\shell\open" /ve /t REG_SZ /d "&Открыть в AIMP" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.TAK\shell\open" /v "MultiSelectModel" /t REG_SZ /d "Player" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.TAK\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\AIMP\AIMP.exe\" \"%%1\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.TAK\shell\open\DropTarget" /v "CLSID" /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.TTA" /ve /t REG_SZ /d "AIMP: The True Audio" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.TTA\CLSID" /ve /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.TTA\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\Icons\Cascade.dll,6" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.TTA\shell\open" /ve /t REG_SZ /d "&Открыть в AIMP" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.TTA\shell\open" /v "MultiSelectModel" /t REG_SZ /d "Player" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.TTA\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\AIMP\AIMP.exe\" \"%%1\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.TTA\shell\open\DropTarget" /v "CLSID" /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.UMX" /ve /t REG_SZ /d "AIMP: Unreal Music File" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.UMX\CLSID" /ve /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.UMX\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\Icons\Cascade.dll,4" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.UMX\shell\open" /ve /t REG_SZ /d "&Открыть в AIMP" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.UMX\shell\open" /v "MultiSelectModel" /t REG_SZ /d "Player" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.UMX\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\AIMP\AIMP.exe\" \"%%1\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.UMX\shell\open\DropTarget" /v "CLSID" /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.W64" /ve /t REG_SZ /d "AIMP: Sony Wave64" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.W64\CLSID" /ve /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.W64\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\Icons\Cascade.dll,11" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.W64\shell\open" /ve /t REG_SZ /d "&Открыть в AIMP" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.W64\shell\open" /v "MultiSelectModel" /t REG_SZ /d "Player" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.W64\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\AIMP\AIMP.exe\" \"%%1\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.W64\shell\open\DropTarget" /v "CLSID" /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.WAV" /ve /t REG_SZ /d "AIMP: Microsoft Wave" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.WAV\CLSID" /ve /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.WAV\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\Icons\Cascade.dll,11" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.WAV\shell\open" /ve /t REG_SZ /d "&Открыть в AIMP" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.WAV\shell\open" /v "MultiSelectModel" /t REG_SZ /d "Player" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.WAV\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\AIMP\AIMP.exe\" \"%%1\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.WAV\shell\open\DropTarget" /v "CLSID" /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.WAX" /ve /t REG_SZ /d "AIMP: WMP Playlist" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.WAX\CLSID" /ve /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.WAX\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\Icons\Cascade.dll,9" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.WAX\shell\open" /ve /t REG_SZ /d "&Открыть в AIMP" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.WAX\shell\open" /v "MultiSelectModel" /t REG_SZ /d "Player" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.WAX\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\AIMP\AIMP.exe\" \"%%1\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.WAX\shell\open\DropTarget" /v "CLSID" /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.WMA" /ve /t REG_SZ /d "AIMP: Windows Media Audio" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.WMA\CLSID" /ve /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.WMA\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\Icons\Cascade.dll,12" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.WMA\shell\open" /ve /t REG_SZ /d "&Открыть в AIMP" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.WMA\shell\open" /v "MultiSelectModel" /t REG_SZ /d "Player" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.WMA\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\AIMP\AIMP.exe\" \"%%1\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.WMA\shell\open\DropTarget" /v "CLSID" /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.WV" /ve /t REG_SZ /d "AIMP: WavPack" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.WV\CLSID" /ve /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.WV\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\Icons\Cascade.dll,11" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.WV\shell\open" /ve /t REG_SZ /d "&Открыть в AIMP" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.WV\shell\open" /v "MultiSelectModel" /t REG_SZ /d "Player" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.WV\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\AIMP\AIMP.exe\" \"%%1\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.WV\shell\open\DropTarget" /v "CLSID" /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.XM" /ve /t REG_SZ /d "AIMP: Fast Tracker Module" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.XM\CLSID" /ve /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.XM\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\Icons\Cascade.dll,4" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.XM\shell\open" /ve /t REG_SZ /d "&Открыть в AIMP" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.XM\shell\open" /v "MultiSelectModel" /t REG_SZ /d "Player" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.XM\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\AIMP\AIMP.exe\" \"%%1\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.XM\shell\open\DropTarget" /v "CLSID" /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.XSPF" /ve /t REG_SZ /d "AIMP: XML Shareable Playlist Format" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.XSPF\CLSID" /ve /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.XSPF\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\Icons\Cascade.dll,9" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.XSPF\shell\open" /ve /t REG_SZ /d "&Открыть в AIMP" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.XSPF\shell\open" /v "MultiSelectModel" /t REG_SZ /d "Player" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.XSPF\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\AIMP\AIMP.exe\" \"%%1\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.AssocFile.XSPF\shell\open\DropTarget" /v "CLSID" /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.TDropTarget" /ve /t REG_SZ /d "AIMP" /f
Reg.exe add "HKLM\SOFTWARE\Classes\AIMP.TDropTarget\CLSID" /ve /t REG_SZ /d "{0041494D-5033-4472-6F70-546172676574}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\CLSID\{0041494D-5033-4472-6F70-546172676574}" /ve /t REG_SZ /d "AIMP" /f
Reg.exe add "HKLM\SOFTWARE\Classes\CLSID\{0041494D-5033-4472-6F70-546172676574}\LocalServer32" /ve /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\AIMP.exe" /f
Reg.exe add "HKLM\SOFTWARE\Classes\CLSID\{0041494D-5033-4472-6F70-546172676574}\ProgID" /ve /t REG_SZ /d "AIMP.TDropTarget\\" /f
Reg.exe add "HKLM\SOFTWARE\Classes\CLSID\{1F77B17B-F531-44DB-ACA4-76ABB5010A28}" /ve /t REG_SZ /d "AIMP ShellExt Unit" /f
Reg.exe add "HKLM\SOFTWARE\Classes\CLSID\{1F77B17B-F531-44DB-ACA4-76ABB5010A28}\InprocServer32" /ve /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\System\aimp_menu64.dll" /f
Reg.exe add "HKLM\SOFTWARE\Classes\CLSID\{1F77B17B-F531-44DB-ACA4-76ABB5010A28}\InprocServer32" /v "ThreadingModel" /t REG_SZ /d "Apartment" /f
Reg.exe add "HKLM\SOFTWARE\Classes\Directory\shellex\ContextMenuHandlers\AIMP" /ve /t REG_SZ /d "{1F77B17B-F531-44DB-ACA4-76ABB5010A28}" /f
Reg.exe add "HKLM\SOFTWARE\Classes\Wow6432Node\CLSID\{1F77B17B-F531-44DB-ACA4-76ABB5010A28}" /ve /t REG_SZ /d "AIMP ShellExt Unit" /f
Reg.exe add "HKLM\SOFTWARE\Classes\Wow6432Node\CLSID\{1F77B17B-F531-44DB-ACA4-76ABB5010A28}\InprocServer32" /ve /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\System\aimp_menu32.dll" /f
Reg.exe add "HKLM\SOFTWARE\Classes\Wow6432Node\CLSID\{1F77B17B-F531-44DB-ACA4-76ABB5010A28}\InprocServer32" /v "ThreadingModel" /t REG_SZ /d "Apartment" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP" /ve /t REG_SZ /d "AIMP" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP" /v "IconLibrary" /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\Icons\Cascade.dll" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\Capabilities" /v "ApplicationDescription" /t REG_SZ /d "AIMP Audio Player" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\Capabilities" /v "ApplicationIcon" /t REG_SZ /d "\"C:\TotalCmd\_Media\AIMP\AIMP.exe,0\"" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\Capabilities" /v "ApplicationName" /t REG_SZ /d "AIMP" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\Capabilities" /v "ApplicationVersion" /t REG_DWORD /d "503" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\Capabilities\FileAssociations" /v ".AAC" /t REG_SZ /d "AIMP.AssocFile.AAC" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\Capabilities\FileAssociations" /v ".AC3" /t REG_SZ /d "AIMP.AssocFile.AC3" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\Capabilities\FileAssociations" /v ".ACS2" /t REG_SZ /d "AIMP.AssocFile.ACS2" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\Capabilities\FileAssociations" /v ".ACS3" /t REG_SZ /d "AIMP.AssocFile.ACS3" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\Capabilities\FileAssociations" /v ".ACS4" /t REG_SZ /d "AIMP.AssocFile.ACS4" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\Capabilities\FileAssociations" /v ".ACS5" /t REG_SZ /d "AIMP.AssocFile.ACS5" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\Capabilities\FileAssociations" /v ".AIF" /t REG_SZ /d "AIMP.AssocFile.AIF" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\Capabilities\FileAssociations" /v ".AIFC" /t REG_SZ /d "AIMP.AssocFile.AIFC" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\Capabilities\FileAssociations" /v ".AIFF" /t REG_SZ /d "AIMP.AssocFile.AIFF" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\Capabilities\FileAssociations" /v ".aimppack" /t REG_SZ /d "AIMP.AssocFile.AIMPPACK" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\Capabilities\FileAssociations" /v ".AIMPPL" /t REG_SZ /d "AIMP.AssocFile.AIMPPL" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\Capabilities\FileAssociations" /v ".AIMPPL4" /t REG_SZ /d "AIMP.AssocFile.AIMPPL4" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\Capabilities\FileAssociations" /v ".APE" /t REG_SZ /d "AIMP.AssocFile.APE" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\Capabilities\FileAssociations" /v ".ASX" /t REG_SZ /d "AIMP.AssocFile.ASX" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\Capabilities\FileAssociations" /v ".CDA" /t REG_SZ /d "AIMP.AssocFile.CDA" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\Capabilities\FileAssociations" /v ".CUE" /t REG_SZ /d "AIMP.AssocFile.CUE" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\Capabilities\FileAssociations" /v ".DFF" /t REG_SZ /d "AIMP.AssocFile.DFF" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\Capabilities\FileAssociations" /v ".DSF" /t REG_SZ /d "AIMP.AssocFile.DSF" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\Capabilities\FileAssociations" /v ".FLA" /t REG_SZ /d "AIMP.AssocFile.FLA" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\Capabilities\FileAssociations" /v ".FLAC" /t REG_SZ /d "AIMP.AssocFile.FLAC" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\Capabilities\FileAssociations" /v ".IT" /t REG_SZ /d "AIMP.AssocFile.IT" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\Capabilities\FileAssociations" /v ".KAR" /t REG_SZ /d "AIMP.AssocFile.KAR" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\Capabilities\FileAssociations" /v ".M3U" /t REG_SZ /d "AIMP.AssocFile.M3U" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\Capabilities\FileAssociations" /v ".M3U8" /t REG_SZ /d "AIMP.AssocFile.M3U8" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\Capabilities\FileAssociations" /v ".M4A" /t REG_SZ /d "AIMP.AssocFile.M4A" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\Capabilities\FileAssociations" /v ".M4B" /t REG_SZ /d "AIMP.AssocFile.M4B" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\Capabilities\FileAssociations" /v ".M4R" /t REG_SZ /d "AIMP.AssocFile.M4R" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\Capabilities\FileAssociations" /v ".MAC" /t REG_SZ /d "AIMP.AssocFile.MAC" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\Capabilities\FileAssociations" /v ".MID" /t REG_SZ /d "AIMP.AssocFile.MID" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\Capabilities\FileAssociations" /v ".MIDI" /t REG_SZ /d "AIMP.AssocFile.MIDI" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\Capabilities\FileAssociations" /v ".MKA" /t REG_SZ /d "AIMP.AssocFile.MKA" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\Capabilities\FileAssociations" /v ".MO3" /t REG_SZ /d "AIMP.AssocFile.MO3" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\Capabilities\FileAssociations" /v ".MOD" /t REG_SZ /d "AIMP.AssocFile.MOD" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\Capabilities\FileAssociations" /v ".MP+" /t REG_SZ /d "AIMP.AssocFile.MP+" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\Capabilities\FileAssociations" /v ".MP1" /t REG_SZ /d "AIMP.AssocFile.MP1" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\Capabilities\FileAssociations" /v ".MP2" /t REG_SZ /d "AIMP.AssocFile.MP2" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\Capabilities\FileAssociations" /v ".MP3" /t REG_SZ /d "AIMP.AssocFile.MP3" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\Capabilities\FileAssociations" /v ".MPC" /t REG_SZ /d "AIMP.AssocFile.MPC" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\Capabilities\FileAssociations" /v ".MPGA" /t REG_SZ /d "AIMP.AssocFile.MPGA" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\Capabilities\FileAssociations" /v ".MTM" /t REG_SZ /d "AIMP.AssocFile.MTM" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\Capabilities\FileAssociations" /v ".OFR" /t REG_SZ /d "AIMP.AssocFile.OFR" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\Capabilities\FileAssociations" /v ".OFS" /t REG_SZ /d "AIMP.AssocFile.OFS" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\Capabilities\FileAssociations" /v ".OGA" /t REG_SZ /d "AIMP.AssocFile.OGA" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\Capabilities\FileAssociations" /v ".OGG" /t REG_SZ /d "AIMP.AssocFile.OGG" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\Capabilities\FileAssociations" /v ".OPUS" /t REG_SZ /d "AIMP.AssocFile.OPUS" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\Capabilities\FileAssociations" /v ".PLS" /t REG_SZ /d "AIMP.AssocFile.PLS" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\Capabilities\FileAssociations" /v ".RMI" /t REG_SZ /d "AIMP.AssocFile.RMI" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\Capabilities\FileAssociations" /v ".S3M" /t REG_SZ /d "AIMP.AssocFile.S3M" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\Capabilities\FileAssociations" /v ".SPX" /t REG_SZ /d "AIMP.AssocFile.SPX" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\Capabilities\FileAssociations" /v ".TAK" /t REG_SZ /d "AIMP.AssocFile.TAK" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\Capabilities\FileAssociations" /v ".TTA" /t REG_SZ /d "AIMP.AssocFile.TTA" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\Capabilities\FileAssociations" /v ".UMX" /t REG_SZ /d "AIMP.AssocFile.UMX" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\Capabilities\FileAssociations" /v ".W64" /t REG_SZ /d "AIMP.AssocFile.W64" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\Capabilities\FileAssociations" /v ".WAV" /t REG_SZ /d "AIMP.AssocFile.WAV" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\Capabilities\FileAssociations" /v ".WAX" /t REG_SZ /d "AIMP.AssocFile.WAX" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\Capabilities\FileAssociations" /v ".WMA" /t REG_SZ /d "AIMP.AssocFile.WMA" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\Capabilities\FileAssociations" /v ".WV" /t REG_SZ /d "AIMP.AssocFile.WV" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\Capabilities\FileAssociations" /v ".XM" /t REG_SZ /d "AIMP.AssocFile.XM" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\Capabilities\FileAssociations" /v ".XSPF" /t REG_SZ /d "AIMP.AssocFile.XSPF" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\AIMP.exe,0" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\InstallInfo" /v "HideIconsCommand" /t REG_SZ /d "\"C:\TotalCmd\_Media\AIMP\Elevator.exe\" /REG=R0" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\InstallInfo" /v "IconsVisible" /t REG_DWORD /d "1" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\InstallInfo" /v "ReinstallCommand" /t REG_SZ /d "\"C:\TotalCmd\_Media\AIMP\Elevator.exe\" /REG=R1" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\InstallInfo" /v "ShowIconsCommand" /t REG_SZ /d "\"C:\TotalCmd\_Media\AIMP\Elevator.exe\" /REG=R1" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\AIMP\shell\open\command" /ve /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\AIMP.exe" /f
Reg.exe add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\App Paths\AIMP.exe" /ve /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\AIMP.exe" /f
Reg.exe add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\AutoplayHandlers\EventHandlers\PlayCDAudioOnArrival" /v "AIMP.EventCDA" /t REG_SZ /d "" /f
Reg.exe add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\AutoplayHandlers\EventHandlers\PlayMusicFilesOnArrival" /v "AIMP.EventMusic" /t REG_SZ /d "" /f
Reg.exe add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\AutoplayHandlers\EventHandlers\UnknownContentOnArrival" /v "AIMP.EventMusic" /t REG_SZ /d "" /f
Reg.exe add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\AutoplayHandlers\Handlers\AIMP.EventCDA" /v "DefaultIcon" /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\AIMP.exe,0" /f
Reg.exe add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\AutoplayHandlers\Handlers\AIMP.EventMusic" /v "DefaultIcon" /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\AIMP.exe,0" /f
Reg.exe add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Shell Extensions\Approved" /v "{1F77B17B-F531-44DB-ACA4-76ABB5010A28}" /t REG_SZ /d "AIMP ShellExt Unit" /f
Reg.exe add "HKLM\SOFTWARE\RegisteredApplications" /v "AIMP" /t REG_SZ /d "Software\Clients\Media\AIMP\Capabilities\\" /f
Reg.exe add "HKLM\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Shell Extensions\Approved" /v "{1F77B17B-F531-44DB-ACA4-76ABB5010A28}" /t REG_SZ /d "AIMP ShellExt Unit" /f
Reg.exe add "HKU\S-1-5-21-3285782313-3826903903-708455223-1000\SOFTWARE\Classes\AIMP.EventCDA" /ve /t REG_SZ /d "AIMP" /f
Reg.exe add "HKU\S-1-5-21-3285782313-3826903903-708455223-1000\SOFTWARE\Classes\AIMP.EventCDA\shell\open\command" /ve /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\AIMP.exe /CDA %%1" /f
Reg.exe add "HKU\S-1-5-21-3285782313-3826903903-708455223-1000\SOFTWARE\Classes\AIMP.EventMusic" /ve /t REG_SZ /d "AIMP" /f
Reg.exe add "HKU\S-1-5-21-3285782313-3826903903-708455223-1000\SOFTWARE\Classes\AIMP.EventMusic\shell\open\command" /ve /t REG_SZ /d "C:\TotalCmd\_Media\AIMP\AIMP.exe /DIR %%1" /f

SetUserFTA.exe fta-AIMP.cfg
Exit

:IsAdmin
Reg.exe query "HKU\S-1-5-19\Environment"
If Not %ERRORLEVEL% EQU 0 (
 Cls & Echo You must have administrator rights to continue ... 
 Pause & Exit
)
Cls
goto:eof
