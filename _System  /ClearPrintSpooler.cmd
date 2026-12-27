@chcp 65001 >nul
title Перезапуск очереди печати
sc stop Spooler & del /q /f %systemroot%\System32\spool\PRINTERS\*.* & sc start Spooler
