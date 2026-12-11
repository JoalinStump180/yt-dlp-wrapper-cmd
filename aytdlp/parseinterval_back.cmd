@echo off



goto :do


Purpose :

Usage/format :








goto :eof


:help

        help


goto :eof

purpose :  parse the '2 1 3 4 5 6 7 8 9 13 14 15 16 17 44'  back into  2  1-9 13-17 44
and calc the max continuous interval size alongwith , 

:DO

if /i "%~1"=="call"  call :%2 %3 %4 %5 %6 %7 %8 %9&goto :eof
 
if /i "%~1"=="help"  ( call heredoc %~dpnx0&goto :eof)




:parseinterval_back   2  1-9 13-17 44
echo in :parseinterval_BACK.cmd %*


set arg1=%~1
if not defined arg1 echo parseinterval   2  1-9 13-17 44 , result is in interval_Acc&goto :eof

echo parseinterval_BACK.cmd:LEAVE

goto :eof

















goto :eof













goto :eof















































:tasay



 start nircmdc qboxcom "%~3 %~4 %~5 %~6 %~7 %~8 %~9"  "%~nx0"

goto :eof

:touchclear
md "%~dp1"
echo: 2>"%~1"
:touch
md "%~dp1"
if not exist "%~1" echo: 2>"%~1"

goto :eof
:manglename
 set manglename=

 set "mangledpnx="
set "input=%~1"
if defined input set "input=%input:!=_eklate%"
rem if not exist "%input%" set manglename=&goto :eof
setlocal enabledelayedexpansion
if defined input set "input=!input:&=_!"
if defined input set "input=!input:>=_!"
if defined input set "input=!input:<=_!"
if defined input set "input=!input:|=_!"


if defined input set "input=!input:;=_!"
if defined input set "input=!input::=_!"
if defined input set "input=!input: =_!"
if defined input set "input=!input:\=_!"
if defined input set "input=!input:/=_!"
if defined input set "input=!input:+=_!"
if defined input set "input=!input:-=_!"
if defined input set "input=!input:?=_!"

if defined input set input=!input:%%=!

endlocal&set "input=%input%"

set test=

                 rem    goto :mangledone


if defined input for /f "tokens=1-12 delims==*" %%a in (  "%input%"   )  do  (
setlocal enabledelayedexpansion
 set "input=%%a"
 set test=%%b
 if defined test set "input=!input!_Star_%%b"
 
  set test=%%c
 if defined test set "input=!input!_Star_%%c"
 
 
  set test=%%d
 if defined test set "input=!input!_Star_%%d"
 
  set test=%%e
 if defined test set "input=!input!_Star_%%e"
 
  set test=%%f
 if defined test set "input=!input!_Star_%%f"
  set test=%%g
 if defined test set "input=!input!_Star_%%g%%h%%i%%j%%k%%l"
 
 
 if defined input for /f  "delims="  %%G in  ("!input!") do  endlocal&set "input=%%G"
 
 

)


:mangledone
if defined input set "manglename=%input%"

if defined input set "mangledpnx=%input%"


goto :eof
:cdtt

for %%d in ("%~1") do if exist "%~1" ( 

echo %%~dd and cd "%%~dpnxd"
%%~dd&cd "%%~dpnxd"

)
goto :eof
:if %1 %2 %3 %4 %5

set ret=0
if %* set ret=1

set /a 3/ret 2>nul 1>nul
goto :eof

goto :eof
goto :eof