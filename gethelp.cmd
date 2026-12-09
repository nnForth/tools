@echo off

echo Usage: call gethelp.cmd absolute_dest_dir help_file1.zip {help_fileN.zip}

set DSTDIR=%1
echo HOME=%HOME%, DSTDIR=%DSTDIR%

set HELPDIR="%HOME%\src\help"

if not exist "%HELPDIR%" md "%HELPDIR%"
pushd "%HELPDIR%"

:loop
set ZIPFILE=%2

if "%ZIPFILE%"=="" GOTO exit

echo ZIPFILE=%ZIPFILE%

call wget -e continue=off -N http://www.nncron.ru/download/%ZIPFILE%

if exist %ZIPFILE% goto unzip_help

echo ERROR: file %ZIPFILE% not exists
goto exit

:unzip_help

echo unzipping %HELPFILE%
unzip -o %ZIPFILE% -d %DSTDIR%

shift

GOTO loop

:exit
popd