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


set c=

for (                                               )
        set downloading=0
      
       for /f "tokens=1*  delims=="   ( 'set yt_downloading[ 2^>nul  '  )  do   set downloading=1&set /a c=%%b+1&call set %%a=%%c%%



        if not defined yt_downloading[%taskid%]   set yt_downloading[%taskid%]=1

in hit of yt_finish:

         set yt_downloading[%taskid%]=
        

      >nul 2>nul set /a 3/downloading|| goto     :postfor

      end for 


    :postfor





goto :eof













goto :eof















































:tasay



 start autooff /A /M 7 /T2 0 0 0 0 /O "%~1"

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