@echo off



goto :do


Purpose :

Usage/format :








goto :eof


:help

        help


goto :eof
:DO

if /i "%~1"=="call"  call :%2 %3 %4 %5 %6 %7 %8 %9&goto :eof
 
if /i "%~1"=="help"  ( call heredoc %~dpnx0&goto :eof)

:parseinterval   2  1-9 13-17 44
echo parseinterval.cmd:enter %*


rem set arg1=%~1
rem if not defined arg1 echo parseinterval   2  1-9 13-17 44 , result is in interval_Acc&goto :eof

call setclear interval_acc
call setclear interval_hash
 
rem  a is each item ,  b  and d is the left-right pair in the item  ,  if d is defined , 
set ps=%*
if not defined ps goto :eof
set "ps=%ps:"=%"
if not defined ps goto :eof





set interval_Acc_txt=
set interval_Acc_dir=
for %%a in ("%ps: =" "%")  do for /f  "tokens=1* delims=-:" %%b in ( %%a)  do  (

set d=
 set e=1
     echo b is %%b
     set num_b=
     set num_c=
     set num_b=%%b
     set /a num_b=num_b
     set  num_c=%%c
     set /a num_c=num_c
     if not defined num_c set /a num_c=num_b
     call :if %%num_b%% %% equ %%b&&   for /f "delims="     %%d in ("%%c") do (
      set d=on
      set use_listdate=
                for /l %%e in (%%b 1 %%c)  do   if not defined interval_hash[%%e]  (
                
 
                if %%e gtr 19000000 set use_listdate=1
                
                if not defined use_listdate call set interval_acc=%%interval_acc%% %%e&set interval_hash[%%e]=on
                
 
                
                )
                
              call :if %%num_c%% %% equ %%c&&  if defined use_listdate for  /f "delims="  %%e in ('listdate1 %%b %%c') do call set interval_acc=%%interval_acc%% %%e&set interval_hash[%%e]=on
      )
      rem end if
rem in case of that item is not in form of "start-end" format , only "start" format. 
   call :if %%num_b%% %% equ %%b&& if not defined d if not defined interval_hash[%%b] call set interval_acc=%%interval_acc%% %%b&set interval_hash[%%b]=on
)



echo parseinterval.cmd:LEAVE

goto :eof

:acctxt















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