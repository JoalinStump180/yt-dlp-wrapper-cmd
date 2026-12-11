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



if not exist %~sdp0\%~n0 md %~sdp0\%~n0




:findempty
set rand=%random%
set tfile=%~sdp0\%~n0\ytq_%rand%.txt
if   /i  "%~1"=="add"  (if not exist  %tfile% (echo:%*>%tfile%&goto :findempty_end)  else goto :findempty) else goto :eof

:findempty_end




rem and in the end of youtube.cmd or  ytguard.cmd  , add clause like this:


if "%~1%~1"=="" (



call :yt_pool_check||goto :eof

call :yt_queue_serve
)



goto :eof




goto :eof

:yt_pool_check
    set ytinstcc=0
    set ret=0
     for /f "delims="  %%a in  ('tasklist  /fi "windowtitle eq ¹ÜÀíÔ±:  yt_downloading*"') do set /a ytinstcc+=1



    if  %ytinstcc% leq 13 (

    call yt_enqueue add  %file% - will add file's 'content'   and   'force content'  into    %~sdp0\yt_queue\ytq*.txt
    set ret=1
    rem call yt_queueguard add  %file%
    goto :yt_pool_check_end
    )
     :yt_pool_check_end

    >nul 2>nul set /a 3/ret
goto :eof



rem rule   :

        in resume_helper1 routine :
        
        no modification
        

goto :eof        
:randdir_delete_rule
  
       add     if not exist  %targettempdir%\ytq*.txt
                  in the if --if --if  clause , 


goto :eof


:yt_queue_serve
ECHO IN :yt_queue_serve %*
ECHO IN :yt_queue_serve_part1 %*
if "%cd%"=="%cdtemp%\youtubetemp" (set dummy=)  else echo  1. CURRENT DIR: is not %CDtemp%&GOTO :EOF

if not exist .\%targettempdir_copy%\ytq*.txt    goto :yt_queue_serve_part2


for /r  ".\" %%a in (ytq*.txt) do (


rem later you can call yt call resumeq / call yt call resumeq X
set YT_resume_from=ytq*.txt

call :resume "%targettempdir_copy%\"

rem do only 1 a time 
goto :eof



)




 :yt_queue_serve_part2
        echo in :yt_queue_serve_part2

        call :cdtt %cdtemp%
        if "%cd%"=="%cdtemp%" (set dummy=)  else echo 2. CURRENT DIR: is not %CDtemp%&GOTO :EOF

        rem assert targettempdir is defined ,  let use it the 2nd time !
        rem and..

        rem using below logic , we can maximize the change that %~sdp0\yt_queue\ytq*.txt  is not being downloaded : 

        >nul 2>nul set /a 3/yt_finish&&for %%a in (%~sdp0\yt_queue\ytq*.txt) do  (
        call :movelabel "%%a" .\youtubetemp\%targettempdir_copy%\&&goto :eof 


        )

  :yt_queue_serve_END
goto :eof






:yt_queue_serve_suc_obs
echo in :yt_queue_serve_suc %*


for    /f "delims="  %%b  in    ('findstr /l /i /c:"%ytcmdline%" %~sdp0\yt_queue\ytq*.txt           ') do (
del /q "%%b" 
)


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