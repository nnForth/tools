@echo off

echo Usage: call getreadme.cmd abs_dest_dir proj_name lang1 {langN}

set DSTDIR=%1
set PROJECT=%2
echo HOME=%HOME%, DSTDIR=%DSTDIR%, PROJECT=%PROJECT%

pushd %DSTDIR%

call wget -e continue=off -N http://www.nncron.ru/translation/%PROJECT%/license.txt
call wget -e continue=off -N http://www.nncron.ru/translation/%PROJECT%/license.rus
ren license.rus license.rus.txt

call wget -e continue=off -N http://www.nncron.ru/translation/%PROJECT%/readme.txt

:loop
set LANG=%3
if "%LANG%"=="" goto exit

call wget -e continue=off -N http://www.nncron.ru/translation/%PROJECT%/readme.%LANG%.txt
shift
goto loop

:exit
popd

