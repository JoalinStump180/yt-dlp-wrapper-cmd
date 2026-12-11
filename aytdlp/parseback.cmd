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


rem know issue: use 9999 as EOF, so this EOF mark   ,if forms countinous with the last one 9998  , will NEVER be merged into 9998
rem know issue: use first integer as BOF, so this BOF mark   ,if forms countinous with the latter ones 1010  , will BE merged into 1010, be will be displayed singlely first. 

echo: 2>"%~sdp0\parseback_src.txt"  

cls
for %%b in (


"1009 2 1037 "
"1009 1 1011 "
"1028 2 1068 "
"1066 1 1068 "
"9980 1 9980 "
"9980 1 9980 "
"9990 1 9997 "
"9998 1 9999 "


) do echo:input:%%~b&for /L %%a  in (%%~b) do echo:%%a>>"%~sdp0\parseback_src.txt"


:step2


        type "%~sdp0\parseback_src.txt"|sort |uniq>"%~sdp0\parseback_src_sort1.txt"
        
        rem type "%~sdp0\parseback_src_sort1.txt"
         
        echo;----------
        echo;----------
 
      set last=1009
      set globalmax=0
      for %%a in  (cstart curr cend) do set %%a=
      
      for /f "tokens=1* delims=:" %%a in (%~sdp0\parseback_src_sort1.txt) do (
      set ctest=1
      set /a last=curr
     >nul 2>nul set /a 3/last|| set last=1009
      set curr=%%a
      if not defined  cstart  set cstart=%%a
      set /a ctest=curr-last-1
       
     <nul 1>&2 set/p=%%a:
     
      >nul 2>nul set /a 3/ctest&&   ( 
      call :if "%%cstart%%" neq "%%last%%" &&  (call  echo        ,DISP:cstart:%%cstart%%, cend:%%last%%    &set /a localmax  = last - cstart      
              set localmax
              call :if %%localmax%% gtr %%globalmax%% && set /a globalmax=localmax
      
                   )
      set cstart=%%a
      echo  DISP2:%%a
      )
      
      rem use 9999 as EOF
      
       if "%%a"=="9999" ( 
      call :if "%%cstart%%" neq "%%last%%" && ( call  echo        ,DISP:cstart:%%cstart%%, cend:%%last%%       &set /a localmax  = last - cstart  
      
      
        call :if %%localmax%% gtr %%globalmax%% && set /a globalmax=localmax
                   )
      set cstart=%%a
      echo  DISP2:%%a
      )
      
      )
        
        
set localmax
set globalmax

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