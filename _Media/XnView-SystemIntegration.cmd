@Echo Off
Title XnViewMP System Integration
cd %systemroot%\system32
call :IsAdmin

REM ; Created by SLayer
REM ; HCR Section -----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
Reg.exe add "HKCR\Applications\xnviewmp.exe\shell\open\command" /ve /t REG_SZ /d "\"c:\TotalCmd\_Media\XnViewMP\xnviewmp.exe\" \"%%1\"" /f
Reg.exe add "HKCR\Applications\xnviewmp.exe\DefaultIcon" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\xnviewmp.exe\",0" /f
Reg.exe add "HKCR\XnViewMP.arw" /ve /t REG_SZ /d "ARW Файл изображения" /f
Reg.exe add "HKCR\XnViewMP.arw\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\XnViewMP\FileIcons\raw.ico" /f
Reg.exe add "HKCR\XnViewMP.arw\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\xnviewmp.exe\" \"%%1\"" /f
Reg.exe add "HKCR\XnViewMP.avif" /ve /t REG_SZ /d "AVIF Файл изображения" /f
Reg.exe add "HKCR\XnViewMP.avif\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\XnViewMP\FileIcons\avif.ico" /f
Reg.exe add "HKCR\XnViewMP.avif\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\xnviewmp.exe\" \"%%1\"" /f
Reg.exe add "HKCR\XnViewMP.bmp" /ve /t REG_SZ /d "BMP Файл изображения" /f
Reg.exe add "HKCR\XnViewMP.bmp\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\XnViewMP\FileIcons\bmp.ico" /f
Reg.exe add "HKCR\XnViewMP.bmp\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\xnviewmp.exe\" \"%%1\"" /f
Reg.exe add "HKCR\XnViewMP.cr2" /ve /t REG_SZ /d "CR2 Файл изображения" /f
Reg.exe add "HKCR\XnViewMP.cr2\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\XnViewMP\FileIcons\raw.ico" /f
Reg.exe add "HKCR\XnViewMP.cr2\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\xnviewmp.exe\" \"%%1\"" /f
Reg.exe add "HKCR\XnViewMP.cr3" /ve /t REG_SZ /d "CR3 Файл изображения" /f
Reg.exe add "HKCR\XnViewMP.cr3\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\XnViewMP\FileIcons\raw.ico" /f
Reg.exe add "HKCR\XnViewMP.cr3\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\xnviewmp.exe\" \"%%1\"" /f
Reg.exe add "HKCR\XnViewMP.crw" /ve /t REG_SZ /d "CRW Файл изображения" /f
Reg.exe add "HKCR\XnViewMP.crw\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\XnViewMP\FileIcons\raw.ico" /f
Reg.exe add "HKCR\XnViewMP.crw\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\xnviewmp.exe\" \"%%1\"" /f
Reg.exe add "HKCR\XnViewMP.cur" /ve /t REG_SZ /d "CUR Файл изображения" /f
Reg.exe add "HKCR\XnViewMP.cur\DefaultIcon" /ve /t REG_SZ /d "%%1" /f
Reg.exe add "HKCR\XnViewMP.cur\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\xnviewmp.exe\" \"%%1\"" /f
Reg.exe add "HKCR\XnViewMP.dds" /ve /t REG_SZ /d "DDS Файл изображения" /f
Reg.exe add "HKCR\XnViewMP.dds\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\XnViewMP\FileIcons\generic.ico" /f
Reg.exe add "HKCR\XnViewMP.dds\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\xnviewmp.exe\" \"%%1\"" /f
Reg.exe add "HKCR\XnViewMP.dng" /ve /t REG_SZ /d "DNG Файл изображения" /f
Reg.exe add "HKCR\XnViewMP.dng\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\XnViewMP\FileIcons\raw.ico" /f
Reg.exe add "HKCR\XnViewMP.dng\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\xnviewmp.exe\" \"%%1\"" /f
Reg.exe add "HKCR\XnViewMP.emf" /ve /t REG_SZ /d "EMF Файл изображения" /f
Reg.exe add "HKCR\XnViewMP.emf\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\XnViewMP\FileIcons\emf.ico" /f
Reg.exe add "HKCR\XnViewMP.emf\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\xnviewmp.exe\" \"%%1\"" /f
Reg.exe add "HKCR\XnViewMP.exr" /ve /t REG_SZ /d "EXR Файл изображения" /f
Reg.exe add "HKCR\XnViewMP.exr\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\XnViewMP\FileIcons\exr.ico" /f
Reg.exe add "HKCR\XnViewMP.exr\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\xnviewmp.exe\" \"%%1\"" /f
Reg.exe add "HKCR\XnViewMP.generic\DefaultIcon" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\FileIcons\generic.ico\"" /f
Reg.exe add "HKCR\XnViewMP.generic\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\xnviewmp.exe\" \"%%1\"" /f
Reg.exe add "HKCR\XnViewMP.gif" /ve /t REG_SZ /d "GIF Файл изображения" /f
Reg.exe add "HKCR\XnViewMP.gif\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\XnViewMP\FileIcons\gif.ico" /f
Reg.exe add "HKCR\XnViewMP.gif\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\xnviewmp.exe\" \"%%1\"" /f
Reg.exe add "HKCR\XnViewMP.hdr" /ve /t REG_SZ /d "HDR Файл изображения" /f
Reg.exe add "HKCR\XnViewMP.hdr\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\XnViewMP\FileIcons\hdr.ico" /f
Reg.exe add "HKCR\XnViewMP.hdr\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\xnviewmp.exe\" \"%%1\"" /f
Reg.exe add "HKCR\XnViewMP.heic" /ve /t REG_SZ /d "HEIC Файл изображения" /f
Reg.exe add "HKCR\XnViewMP.heic\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\XnViewMP\FileIcons\heic.ico" /f
Reg.exe add "HKCR\XnViewMP.heic\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\xnviewmp.exe\" \"%%1\"" /f
Reg.exe add "HKCR\XnViewMP.heif" /ve /t REG_SZ /d "HEIC Файл изображения" /f
Reg.exe add "HKCR\XnViewMP.heif\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\XnViewMP\FileIcons\heic.ico" /f
Reg.exe add "HKCR\XnViewMP.heif\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\xnviewmp.exe\" \"%%1\"" /f
Reg.exe add "HKCR\XnViewMP.icns" /ve /t REG_SZ /d "ICNS Файл изображения" /f
Reg.exe add "HKCR\XnViewMP.icns\DefaultIcon" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\FileIcons\generic.ico\"" /f
Reg.exe add "HKCR\XnViewMP.icns\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\xnviewmp.exe\" \"%%1\"" /f
Reg.exe add "HKCR\XnViewMP.ico" /ve /t REG_SZ /d "ICO Файл изображения" /f
Reg.exe add "HKCR\XnViewMP.ico\DefaultIcon" /ve /t REG_SZ /d "%%1" /f
Reg.exe add "HKCR\XnViewMP.ico\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\xnviewmp.exe\" \"%%1\"" /f
Reg.exe add "HKCR\XnViewMP.iff" /ve /t REG_SZ /d "IFF Файл изображения" /f
Reg.exe add "HKCR\XnViewMP.iff\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\XnViewMP\FileIcons\generic.ico" /f
Reg.exe add "HKCR\XnViewMP.iff\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\xnviewmp.exe\" \"%%1\"" /f
Reg.exe add "HKCR\XnViewMP.jfif" /ve /t REG_SZ /d "JPEG Файл изображения" /f
Reg.exe add "HKCR\XnViewMP.jfif\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\XnViewMP\FileIcons\jpg.ico" /f
Reg.exe add "HKCR\XnViewMP.jfif\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\xnviewmp.exe\" \"%%1\"" /f
Reg.exe add "HKCR\XnViewMP.jif" /ve /t REG_SZ /d "JPEG Файл изображения" /f
Reg.exe add "HKCR\XnViewMP.jif\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\XnViewMP\FileIcons\jpg.ico" /f
Reg.exe add "HKCR\XnViewMP.jif\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\xnviewmp.exe\" \"%%1\"" /f
Reg.exe add "HKCR\XnViewMP.jp2" /ve /t REG_SZ /d "JPEG2K Файл изображения" /f
Reg.exe add "HKCR\XnViewMP.jp2\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\XnViewMP\FileIcons\jp2.ico" /f
Reg.exe add "HKCR\XnViewMP.jp2\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\xnviewmp.exe\" \"%%1\"" /f
Reg.exe add "HKCR\XnViewMP.jpc" /ve /t REG_SZ /d "JPEG2K Файл изображения" /f
Reg.exe add "HKCR\XnViewMP.jpc\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\XnViewMP\FileIcons\jp2.ico" /f
Reg.exe add "HKCR\XnViewMP.jpc\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\xnviewmp.exe\" \"%%1\"" /f
Reg.exe add "HKCR\XnViewMP.jpe" /ve /t REG_SZ /d "JPEG Файл изображения" /f
Reg.exe add "HKCR\XnViewMP.jpe\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\XnViewMP\FileIcons\jpg.ico" /f
Reg.exe add "HKCR\XnViewMP.jpe\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\xnviewmp.exe\" \"%%1\"" /f
Reg.exe add "HKCR\XnViewMP.jpeg" /ve /t REG_SZ /d "JPEG Файл изображения" /f
Reg.exe add "HKCR\XnViewMP.jpeg\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\XnViewMP\FileIcons\jpg.ico" /f
Reg.exe add "HKCR\XnViewMP.jpeg\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\xnviewmp.exe\" \"%%1\"" /f
Reg.exe add "HKCR\XnViewMP.jpg" /ve /t REG_SZ /d "JPEG Файл изображения" /f
Reg.exe add "HKCR\XnViewMP.jpg\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\XnViewMP\FileIcons\jpg.ico" /f
Reg.exe add "HKCR\XnViewMP.jpg\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\xnviewmp.exe\" \"%%1\"" /f
Reg.exe add "HKCR\XnViewMP.jxl" /ve /t REG_SZ /d "JPEG-XL Файл изображения" /f
Reg.exe add "HKCR\XnViewMP.jxl\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\XnViewMP\FileIcons\jxl.ico" /f
Reg.exe add "HKCR\XnViewMP.jxl\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\xnviewmp.exe\" \"%%1\"" /f
Reg.exe add "HKCR\XnViewMP.jxr" /ve /t REG_SZ /d "JPEG-XR Файл изображения" /f
Reg.exe add "HKCR\XnViewMP.jxr\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\XnViewMP\FileIcons\generic.ico" /f
Reg.exe add "HKCR\XnViewMP.jxr\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\xnviewmp.exe\" \"%%1\"" /f
Reg.exe add "HKCR\XnViewMP.nef" /ve /t REG_SZ /d "NEF Файл изображения" /f
Reg.exe add "HKCR\XnViewMP.nef\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\XnViewMP\FileIcons\raw.ico" /f
Reg.exe add "HKCR\XnViewMP.nef\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\xnviewmp.exe\" \"%%1\"" /f
Reg.exe add "HKCR\XnViewMP.pbm" /ve /t REG_SZ /d "PBM Файл изображения" /f
Reg.exe add "HKCR\XnViewMP.pbm\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\XnViewMP\FileIcons\generic.ico" /f
Reg.exe add "HKCR\XnViewMP.pbm\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\xnviewmp.exe\" \"%%1\"" /f
Reg.exe add "HKCR\XnViewMP.pcd" /ve /t REG_SZ /d "PCD Файл изображения" /f
Reg.exe add "HKCR\XnViewMP.pcd\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\XnViewMP\FileIcons\generic.ico" /f
Reg.exe add "HKCR\XnViewMP.pcd\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\xnviewmp.exe\" \"%%1\"" /f
Reg.exe add "HKCR\XnViewMP.pcx" /ve /t REG_SZ /d "PCX Файл изображения" /f
Reg.exe add "HKCR\XnViewMP.pcx\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\XnViewMP\FileIcons\pcx.ico" /f
Reg.exe add "HKCR\XnViewMP.pcx\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\xnviewmp.exe\" \"%%1\"" /f
Reg.exe add "HKCR\XnViewMP.pef" /ve /t REG_SZ /d "PEF Файл изображения" /f
Reg.exe add "HKCR\XnViewMP.pef\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\XnViewMP\FileIcons\raw.ico" /f
Reg.exe add "HKCR\XnViewMP.pef\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\xnviewmp.exe\" \"%%1\"" /f
Reg.exe add "HKCR\XnViewMP.pgm" /ve /t REG_SZ /d "PGM Файл изображения" /f
Reg.exe add "HKCR\XnViewMP.pgm\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\XnViewMP\FileIcons\generic.ico" /f
Reg.exe add "HKCR\XnViewMP.pgm\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\xnviewmp.exe\" \"%%1\"" /f
Reg.exe add "HKCR\XnViewMP.pic" /ve /t REG_SZ /d "PIC Файл изображения" /f
Reg.exe add "HKCR\XnViewMP.pic\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\XnViewMP\FileIcons\generic.ico" /f
Reg.exe add "HKCR\XnViewMP.pic\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\xnviewmp.exe\" \"%%1\"" /f
Reg.exe add "HKCR\XnViewMP.png" /ve /t REG_SZ /d "PNG Файл изображения" /f
Reg.exe add "HKCR\XnViewMP.png\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\XnViewMP\FileIcons\png.ico" /f
Reg.exe add "HKCR\XnViewMP.png\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\xnviewmp.exe\" \"%%1\"" /f
Reg.exe add "HKCR\XnViewMP.ppm" /ve /t REG_SZ /d "PPM Файл изображения" /f
Reg.exe add "HKCR\XnViewMP.ppm\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\XnViewMP\FileIcons\generic.ico" /f
Reg.exe add "HKCR\XnViewMP.ppm\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\xnviewmp.exe\" \"%%1\"" /f
Reg.exe add "HKCR\XnViewMP.psd" /ve /t REG_SZ /d "PSD Файл изображения" /f
Reg.exe add "HKCR\XnViewMP.psd\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\XnViewMP\FileIcons\psd.ico" /f
Reg.exe add "HKCR\XnViewMP.psd\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\xnviewmp.exe\" \"%%1\"" /f
Reg.exe add "HKCR\XnViewMP.raf" /ve /t REG_SZ /d "RAF Файл изображения" /f
Reg.exe add "HKCR\XnViewMP.raf\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\XnViewMP\FileIcons\raw.ico" /f
Reg.exe add "HKCR\XnViewMP.raf\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\xnviewmp.exe\" \"%%1\"" /f
Reg.exe add "HKCR\XnViewMP.ras" /ve /t REG_SZ /d "RAS Файл изображения" /f
Reg.exe add "HKCR\XnViewMP.ras\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\XnViewMP\FileIcons\generic.ico" /f
Reg.exe add "HKCR\XnViewMP.ras\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\xnviewmp.exe\" \"%%1\"" /f
Reg.exe add "HKCR\XnViewMP.rle" /ve /t REG_SZ /d "RLE Файл изображения" /f
Reg.exe add "HKCR\XnViewMP.rle\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\XnViewMP\FileIcons\generic.ico" /f
Reg.exe add "HKCR\XnViewMP.rle\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\xnviewmp.exe\" \"%%1\"" /f
Reg.exe add "HKCR\XnViewMP.rw2" /ve /t REG_SZ /d "RW2 Файл изображения" /f
Reg.exe add "HKCR\XnViewMP.rw2\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\XnViewMP\FileIcons\raw.ico" /f
Reg.exe add "HKCR\XnViewMP.rw2\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\xnviewmp.exe\" \"%%1\"" /f
Reg.exe add "HKCR\XnViewMP.sld" /ve /t REG_SZ /d "SLD файл слайдшоу XnView" /f
Reg.exe add "HKCR\XnViewMP.sld\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\XnViewMP\xnviewmp.exe" /f
Reg.exe add "HKCR\XnViewMP.sld\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\xnviewmp.exe\" \"-slide\" \"%%1\"" /f
Reg.exe add "HKCR\XnViewMP.srf" /ve /t REG_SZ /d "SRF Файл изображения" /f
Reg.exe add "HKCR\XnViewMP.srf\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\XnViewMP\FileIcons\raw.ico" /f
Reg.exe add "HKCR\XnViewMP.srf\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\xnviewmp.exe\" \"%%1\"" /f
Reg.exe add "HKCR\XnViewMP.tga" /ve /t REG_SZ /d "TGA Файл изображения" /f
Reg.exe add "HKCR\XnViewMP.tga\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\XnViewMP\FileIcons\tga.ico" /f
Reg.exe add "HKCR\XnViewMP.tga\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\xnviewmp.exe\" \"%%1\"" /f
Reg.exe add "HKCR\XnViewMP.tif" /ve /t REG_SZ /d "TIFF Файл изображения" /f
Reg.exe add "HKCR\XnViewMP.tif\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\XnViewMP\FileIcons\tif.ico" /f
Reg.exe add "HKCR\XnViewMP.tif\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\xnviewmp.exe\" \"%%1\"" /f
Reg.exe add "HKCR\XnViewMP.tiff" /ve /t REG_SZ /d "TIFF Файл изображения" /f
Reg.exe add "HKCR\XnViewMP.tiff\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\XnViewMP\FileIcons\tif.ico" /f
Reg.exe add "HKCR\XnViewMP.tiff\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\xnviewmp.exe\" \"%%1\"" /f
Reg.exe add "HKCR\XnViewMP.webp" /ve /t REG_SZ /d "WEBP Файл изображения" /f
Reg.exe add "HKCR\XnViewMP.webp\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\XnViewMP\FileIcons\webp.ico" /f
Reg.exe add "HKCR\XnViewMP.webp\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\xnviewmp.exe\" \"%%1\"" /f
Reg.exe add "HKCR\XnViewMP.wmf" /ve /t REG_SZ /d "WMF Файл изображения" /f
Reg.exe add "HKCR\XnViewMP.wmf\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\XnViewMP\FileIcons\wmf.ico" /f
Reg.exe add "HKCR\XnViewMP.wmf\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\xnviewmp.exe\" \"%%1\"" /f
Reg.exe add "HKCR\XnViewMP.xbm" /ve /t REG_SZ /d "XBM Файл изображения" /f
Reg.exe add "HKCR\XnViewMP.xbm\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\XnViewMP\FileIcons\generic.ico" /f
Reg.exe add "HKCR\XnViewMP.xbm\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\xnviewmp.exe\" \"%%1\"" /f
Reg.exe add "HKCR\XnViewMP.xpm" /ve /t REG_SZ /d "XPM Файл изображения" /f
Reg.exe add "HKCR\XnViewMP.xpm\DefaultIcon" /ve /t REG_SZ /d "C:\TotalCmd\_Media\XnViewMP\FileIcons\generic.ico" /f
Reg.exe add "HKCR\XnViewMP.xpm\shell\open\command" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\xnviewmp.exe\" \"%%1\"" /f
REM ; HKLM Software Section -----------------------------------------------------------------------------------------------------------------------------------------------------------------
Reg.exe add "HKLM\SOFTWARE\XnViewMP\Capabilities" /v "ApplicationDescription" /t REG_SZ /d "XnViewMP is a fast multi-format graphics browser, viewer, and converter" /f
Reg.exe add "HKLM\SOFTWARE\XnViewMP\Capabilities" /v "ApplicationName" /t REG_SZ /d "XnViewMP for Windows" /f
Reg.exe add "HKLM\SOFTWARE\XnViewMP\Capabilities" /v "ApplicationIcon" /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\xnviewmp.exe\",0" /f
Reg.exe add "HKLM\SOFTWARE\XnViewMP\Capabilities\FileAssociations" /v ".bmp" /t REG_SZ /d "XnViewMP.bmp" /f
Reg.exe add "HKLM\SOFTWARE\XnViewMP\Capabilities\FileAssociations" /v ".gif" /t REG_SZ /d "XnViewMP.gif" /f
Reg.exe add "HKLM\SOFTWARE\XnViewMP\Capabilities\FileAssociations" /v ".jpg" /t REG_SZ /d "XnViewMP.jpg" /f
Reg.exe add "HKLM\SOFTWARE\XnViewMP\Capabilities\FileAssociations" /v ".jpe" /t REG_SZ /d "XnViewMP.jpe" /f
Reg.exe add "HKLM\SOFTWARE\XnViewMP\Capabilities\FileAssociations" /v ".jif" /t REG_SZ /d "XnViewMP.jif" /f
Reg.exe add "HKLM\SOFTWARE\XnViewMP\Capabilities\FileAssociations" /v ".jfif" /t REG_SZ /d "XnViewMP.jfif" /f
Reg.exe add "HKLM\SOFTWARE\XnViewMP\Capabilities\FileAssociations" /v ".jpeg" /t REG_SZ /d "XnViewMP.jpeg" /f
Reg.exe add "HKLM\SOFTWARE\XnViewMP\Capabilities\FileAssociations" /v ".jp2" /t REG_SZ /d "XnViewMP.jp2" /f
Reg.exe add "HKLM\SOFTWARE\XnViewMP\Capabilities\FileAssociations" /v ".jpc" /t REG_SZ /d "XnViewMP.jpc" /f
Reg.exe add "HKLM\SOFTWARE\XnViewMP\Capabilities\FileAssociations" /v ".pcx" /t REG_SZ /d "XnViewMP.pcx" /f
Reg.exe add "HKLM\SOFTWARE\XnViewMP\Capabilities\FileAssociations" /v ".png" /t REG_SZ /d "XnViewMP.png" /f
Reg.exe add "HKLM\SOFTWARE\XnViewMP\Capabilities\FileAssociations" /v ".psd" /t REG_SZ /d "XnViewMP.psd" /f
Reg.exe add "HKLM\SOFTWARE\XnViewMP\Capabilities\FileAssociations" /v ".tga" /t REG_SZ /d "XnViewMP.tga" /f
Reg.exe add "HKLM\SOFTWARE\XnViewMP\Capabilities\FileAssociations" /v ".tif" /t REG_SZ /d "XnViewMP.tif" /f
Reg.exe add "HKLM\SOFTWARE\XnViewMP\Capabilities\FileAssociations" /v ".tiff" /t REG_SZ /d "XnViewMP.tiff" /f
Reg.exe add "HKLM\SOFTWARE\XnViewMP\Capabilities\FileAssociations" /v ".webp" /t REG_SZ /d "XnViewMP.webp" /f
Reg.exe add "HKLM\SOFTWARE\XnViewMP\Capabilities\FileAssociations" /v ".emf" /t REG_SZ /d "XnViewMP.emf" /f
Reg.exe add "HKLM\SOFTWARE\XnViewMP\Capabilities\FileAssociations" /v ".wmf" /t REG_SZ /d "XnViewMP.wmf" /f
Reg.exe add "HKLM\SOFTWARE\XnViewMP\Capabilities\FileAssociations" /v ".avif" /t REG_SZ /d "XnViewMP.avif" /f
Reg.exe add "HKLM\SOFTWARE\XnViewMP\Capabilities\FileAssociations" /v ".jxl" /t REG_SZ /d "XnViewMP.jxl" /f
Reg.exe add "HKLM\SOFTWARE\XnViewMP\Capabilities\FileAssociations" /v ".heic" /t REG_SZ /d "XnViewMP.heic" /f
Reg.exe add "HKLM\SOFTWARE\XnViewMP\Capabilities\FileAssociations" /v ".heif" /t REG_SZ /d "XnViewMP.heif" /f
Reg.exe add "HKLM\SOFTWARE\XnViewMP\Capabilities\FileAssociations" /v ".exr" /t REG_SZ /d "XnViewMP.exr" /f
Reg.exe add "HKLM\SOFTWARE\XnViewMP\Capabilities\FileAssociations" /v ".hdr" /t REG_SZ /d "XnViewMP.hdr" /f
Reg.exe add "HKLM\SOFTWARE\XnViewMP\Capabilities\FileAssociations" /v ".crw" /t REG_SZ /d "XnViewMP.crw" /f
Reg.exe add "HKLM\SOFTWARE\XnViewMP\Capabilities\FileAssociations" /v ".nef" /t REG_SZ /d "XnViewMP.nef" /f
Reg.exe add "HKLM\SOFTWARE\XnViewMP\Capabilities\FileAssociations" /v ".raf" /t REG_SZ /d "XnViewMP.raf" /f
Reg.exe add "HKLM\SOFTWARE\XnViewMP\Capabilities\FileAssociations" /v ".cr2" /t REG_SZ /d "XnViewMP.cr2" /f
Reg.exe add "HKLM\SOFTWARE\XnViewMP\Capabilities\FileAssociations" /v ".arw" /t REG_SZ /d "XnViewMP.arw" /f
Reg.exe add "HKLM\SOFTWARE\XnViewMP\Capabilities\FileAssociations" /v ".dng" /t REG_SZ /d "XnViewMP.dng" /f
Reg.exe add "HKLM\SOFTWARE\XnViewMP\Capabilities\FileAssociations" /v ".pef" /t REG_SZ /d "XnViewMP.pef" /f
Reg.exe add "HKLM\SOFTWARE\XnViewMP\Capabilities\FileAssociations" /v ".srf" /t REG_SZ /d "XnViewMP.srf" /f
Reg.exe add "HKLM\SOFTWARE\XnViewMP\Capabilities\FileAssociations" /v ".rw2" /t REG_SZ /d "XnViewMP.rw2" /f
Reg.exe add "HKLM\SOFTWARE\XnViewMP\Capabilities\FileAssociations" /v ".cr3" /t REG_SZ /d "XnViewMP.cr3" /f
Reg.exe add "HKLM\SOFTWARE\XnViewMP\Capabilities\FileAssociations" /v ".pic" /t REG_SZ /d "XnViewMP.pic" /f
Reg.exe add "HKLM\SOFTWARE\XnViewMP\Capabilities\FileAssociations" /v ".iff" /t REG_SZ /d "XnViewMP.iff" /f
Reg.exe add "HKLM\SOFTWARE\XnViewMP\Capabilities\FileAssociations" /v ".dds" /t REG_SZ /d "XnViewMP.dds" /f
Reg.exe add "HKLM\SOFTWARE\XnViewMP\Capabilities\FileAssociations" /v ".pbm" /t REG_SZ /d "XnViewMP.pbm" /f
Reg.exe add "HKLM\SOFTWARE\XnViewMP\Capabilities\FileAssociations" /v ".pcd" /t REG_SZ /d "XnViewMP.pcd" /f
Reg.exe add "HKLM\SOFTWARE\XnViewMP\Capabilities\FileAssociations" /v ".pgm" /t REG_SZ /d "XnViewMP.pgm" /f
Reg.exe add "HKLM\SOFTWARE\XnViewMP\Capabilities\FileAssociations" /v ".ppm" /t REG_SZ /d "XnViewMP.ppm" /f
Reg.exe add "HKLM\SOFTWARE\XnViewMP\Capabilities\FileAssociations" /v ".ras" /t REG_SZ /d "XnViewMP.ras" /f
Reg.exe add "HKLM\SOFTWARE\XnViewMP\Capabilities\FileAssociations" /v ".rle" /t REG_SZ /d "XnViewMP.rle" /f
Reg.exe add "HKLM\SOFTWARE\XnViewMP\Capabilities\FileAssociations" /v ".xbm" /t REG_SZ /d "XnViewMP.xbm" /f
Reg.exe add "HKLM\SOFTWARE\XnViewMP\Capabilities\FileAssociations" /v ".xpm" /t REG_SZ /d "XnViewMP.xpm" /f
Reg.exe add "HKLM\SOFTWARE\XnViewMP\Capabilities\FileAssociations" /v ".jxr" /t REG_SZ /d "XnViewMP.jxr" /f
Reg.exe add "HKLM\SOFTWARE\XnViewMP\Capabilities\FileAssociations" /v ".ico" /t REG_SZ /d "XnViewMP.ico" /f
Reg.exe add "HKLM\SOFTWARE\XnViewMP\Capabilities\FileAssociations" /v ".cur" /t REG_SZ /d "XnViewMP.cur" /f
Reg.exe add "HKLM\SOFTWARE\XnViewMP\Capabilities\FileAssociations" /v ".sld" /t REG_SZ /d "XnViewMP.sld" /f
Reg.exe add "HKLM\SOFTWARE\XnViewMP\Capabilities\FileAssociations" /v ".icns" /t REG_SZ /d "XnViewMP.icns" /f
REM ; Software Clients Section ---------------------------------------------------------------------------------------------------------------------------------------------------------------
Reg.exe add "HKLM\SOFTWARE\Clients\Media\XnViewMP" /ve /t REG_SZ /d "XnViewMP" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\XnViewMP\Capabilities" /v "ApplicationIcon" /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\xnviewmp.exe\",0" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\XnViewMP\Capabilities" /v "ApplicationName" /t REG_SZ /d "XnViewMP" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\XnViewMP\Capabilities" /v "ApplicationDescription" /t REG_SZ /d "XnViewMP Image Viewer" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\XnViewMP\Capabilities" /v "ApplicationVersion" /t REG_DWORD /d "75" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\XnViewMP\DefaultIcon" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\xnviewmp.exe\",0" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\XnViewMP\InstallInfo" /v "IconsVisible" /t REG_DWORD /d "1" /f
Reg.exe add "HKLM\SOFTWARE\Clients\Media\XnViewMP\shell\open\command" /ve /t REG_SZ /d "\"c:\TotalCmd\_Media\XnViewMP\xnviewmp.exe" /f
REM ; Default programms section ----------------------------------------------------------------------------------------------------------------------------------------------------------
Reg.exe add "HKLM\SOFTWARE\RegisteredApplications" /v "XnViewMP" /t REG_SZ /d "Software\XnViewMP\Capabilities" /f
REM ; Software Classes Section -------------------------------------------------------------------------------------------------------------------------------------------------------------
Reg.exe add "HKLM\SOFTWARE\Classes\Applications\xnviewmp.exe\shell\open\command" /ve /t REG_SZ /d "\"c:\TotalCmd\_Media\XnViewMP\xnviewmp.exe\" \"%%1\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\Applications\xnviewmp.exe\DefaultIcon" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\xnviewmp.exe\",0" /f
Reg.exe add "HKLM\SOFTWARE\Classes\XnViewMP.bmp\DefaultIcon" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\FileIcons\bmp.ico\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\XnViewMP.emf\DefaultIcon" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\FileIcons\emf.ico\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\XnViewMP.generic\DefaultIcon" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\FileIcons\generic.ico\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\XnViewMP.gif\DefaultIcon" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\FileIcons\gif.ico\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\XnViewMP.heic\DefaultIcon" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\FileIcons\heic.ico\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\XnViewMP.icns\DefaultIcon" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\FileIcons\generic.ico\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\XnViewMP.ico\DefaultIcon" /ve /t REG_SZ /d "%%1" /f
Reg.exe add "HKLM\SOFTWARE\Classes\XnViewMP.jp2\DefaultIcon" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\FileIcons\jp2.ico\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\XnViewMP.jpc\DefaultIcon" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\FileIcons\generic.ico\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\XnViewMP.jpg\DefaultIcon" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\FileIcons\jpg.ico\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\XnViewMP.jxl\DefaultIcon" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\FileIcons\jxl.ico\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\XnViewMP.pcx\DefaultIcon" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\FileIcons\pcx.ico\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\XnViewMP.png\DefaultIcon" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\FileIcons\png.ico\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\XnViewMP.psd\DefaultIcon" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\FileIcons\psd.ico\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\XnViewMP.tga\DefaultIcon" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\FileIcons\tga.ico\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\XnViewMP.tif\DefaultIcon" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\FileIcons\tif.ico\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\XnViewMP.webp\DefaultIcon" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\FileIcons\webp.ico\"" /f
Reg.exe add "HKLM\SOFTWARE\Classes\XnViewMP.wmf\DefaultIcon" /ve /t REG_SZ /d "\"C:\TotalCmd\_Media\XnViewMP\FileIcons\wmf.ico\"" /f

SetUserFTA.exe fta-XNVeiwMP.cfg
Exit

:IsAdmin
Reg.exe query "HKU\S-1-5-19\Environment"
If Not %ERRORLEVEL% EQU 0 (
 Cls & Echo You must have administrator rights to continue ... 
 Pause & Exit
)
Cls
goto:eof
