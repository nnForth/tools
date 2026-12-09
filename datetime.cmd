@echo off
rem setting DATE and TIME environment variables

rem ver | findstr "XP" >nul && goto XP
goto XP

for /f "tokens=4 delims=./- " %%i in ('date /t') do (set YEAR=%%i)
for /f "tokens=3 delims=./- " %%i in ('date /t') do (set MONTH=%%i)
for /f "tokens=2 delims=./- " %%i in ('date /t') do (set DAY=%%i)

goto next1

:XP
for /f "tokens=3 delims=./- " %%i in ('date /t') do (set YEAR=%%i)
for /f "tokens=2 delims=./- " %%i in ('date /t') do (set MONTH=%%i)
for /f "tokens=1 delims=./- " %%i in ('date /t') do (set DAY=%%i)

:next1

for /f "tokens=1 delims=:ap " %%i in ('time /t') do (set HOUR=%%i)
for /f "tokens=2 delims=:ap " %%i in ('time /t') do (set MIN=%%i)

if %HOUR% LSS 10 set HOUR=0%HOUR%
rem if %MIN% LSS 10 set MIN=0%MIN%

rem for /f "tokens=2,3,4 delims=. " %%i in ('date /t') do (set date=%%k%%j%%i)

rem for /f "tokens=1,2 delims=:" %%i in ('time /t') do (set time=%%i%%j)

SET DATE=%YEAR%-%MONTH%-%DAY%
SET TIME=%HOUR%-%MIN%

echo (%DATE%) (%TIME%)