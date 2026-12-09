@echo off

call ver.cmd

SET PROG_NAME=%1
if "%1"=="" set PROG_NAME=nncron
SET DEST=%2
if "%2"=="" set DEST=htdocs/download

set VERS="%HOME%/src/versions"

if exist "%VERS%/%PROG_NAME%%VER%.exe" goto qput
echo %HOME%/src/versions/%PROG_NAME%%VER%.exe does not exist
goto exit

:qput
set FTPPUT="%WIN%\NcFTP\ncftpput.exe"
if not exist %FTPPUT% echo %FTPPUT% does not exist
%HOME%\src\cron\nncrond.exe S" Заливать %PROG_NAME%%VER%.exe на фтп?" QUERY HALT
IF %ERRORLEVEL%==0 goto exit
echo put to server

%FTPPUT% -u nncron38 -p %NNFTP% ftp.nncron.ru %DEST% %VERS%/%PROG_NAME%%VER%.exe
if exist "%VERS%\%PROG_NAME%.nsi" %FTPPUT% -u nncron38 -p %NNFTP% ftp.nncron.ru htdocs/download/nsi %VERS%/%PROG_NAME%.nsi

if exist "%VERS%\%PROG_NAME%%VER%.zip" %FTPPUT% -u nncron38 -p %NNFTP% ftp.nncron.ru %DEST% %VERS%/%PROG_NAME%%VER%.zip

:exit
