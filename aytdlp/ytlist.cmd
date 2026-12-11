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


echo YT_DOWNLOADING:
call tasklist /v|fi  YT_DOWNLOADING

echo:
echo:
echo  YT_FINISH:
call tasklist /v /fi "windowtitle eq 管理员:  yt_FINISH*">%~sdpn0_yttemp.txt
call tasklist /v /fi "windowtitle eq 选择 管理员:  YT_FINISH*">>%~sdpn0_yttemp.txt




call taskkill  /fi "windowtitle eq 管理员:  yt_FINISH*"
call taskkill  /fi "windowtitle eq 选择 管理员:  YT_FINISH*"

type %~sdpn0_yttemp.txt placeholder




echo ok


goto :eof













goto :eof

















































:touchforce
echo: 2>"%~1"
:touch
if not exist "%~1" echo: 2>"%~1"

goto :eof
:manglename

set "input=%~1"
rem if not exist "%input%" set manglename=&goto :eof
if defined input set "input=%input::=_%"
if defined input set "input=%input: =_%"
if defined input set "input=%input:\=_%"
if defined input set "input=%input:/=_%"
if defined input set "input=%input:+=_%"
if defined input set "input=%input:-=_%"







if defined input set "manglename=%input%"
set manglename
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