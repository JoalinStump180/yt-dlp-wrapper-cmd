@echo off
goto :do


Purpose :
      make sure  if     one of yt.cmd yt2.cmd ytt ytthis , youtube.cmd    is present , 
      its progress is not interrupted by user's mistake , 
          that is  for cmd.exe title , there is  no '选择 ' before 管理员:
      
Usage/format :








goto :eof


:help

        help


goto :eof
:tasay



 start nircmdc qboxcom "%~1"  "%*"

goto :eof

 rem call :tasay "ytguard is called "
:do2
rem have to do some delay here if 
call timeout /t 10 /nobreak
call timeout /t 10 /nobreak

:DO

if /i "%~1"=="call"  call :%2 %3 %4 %5 %6 %7 %8 %9&goto :eof
 
if /i "%~1"=="help"  ( call heredoc %~dpnx0&goto :eof)


if /i not "%~1"=="vbs" call setclear warnon[

Rem  do not manually launch it , or the cmd window title will be 'title ytguard instance'   
rem and it will suppress  the launching from ytguard.vbs


rem cmdvbs ytguard
rem  start wscript ytguard.vbs


rem set debugdev=%~sdpn0_log.txt
set debugdev=nul

set /a ytg_to_limit=23

:ytguard_start
 


:ensure_1instance


set cc=0
set cc
rem 2:
rem  C:\Windows\system32\cmd.exe /c wim cmd|fi ytguard.cmd
rem   C:\Windows\system32\cmd.exe  /S /D /c" fi ytguard.cmd"



rem tasklist /fi is changeing the title of this window !
rem TODO :should change the following logic into wim2 cmd|fi ytguard


rem however  geq 2 means there can be at most 2 instance ytguard at the same time , not bad
title %random%
echo 管理员:
for  /f "delims="   %%a in ('tasklist    /fi  "windowtitle eq 管理员:  ytg*" ^|fi cmd') do (
echo:%%a
set /a cc+=1
)
echo:
echo 选择 管理员:
for  /f "delims="   %%a in ('tasklist /fi  "windowtitle eq 选择 管理员:  ytg*"  ^|fi cmd') do (

echo:%%a
set /a cc+=1
)
echo:
echo:
echo:
set cc

if %cc% geq 1 for /l %%a in (1 1 3) do echo %~n0 AT LEAST EXIST 1 YTGUARD.CMD INSTANCE
if %cc% geq 1 (

echo %~n0   if params 1 is 'vbs' ,allows only 1 instance!!

rem call :tasay "there is already a "


REM logic like spinlock  - let the limitation falls only on "" and "vbs"

if  "%~1"=="vbs"  goto :eof

)


rem identity myself as ytguard. 
REM logic like spinlock  - let the limitation falls only on "" and "vbs"
if "%~1"=="vbs" title ytguard instance
if "%~1"=="" title ytguard instance


if not "%~1"=="vbs" if not "%~1"=="" title %~1 ytguard instance



:loop

call setclear warnon[
rem make sure in fi.cmd there is findstr /i  ,  /i means   case-insensitive , 
:loop1



if exist  "%~sdp0\kill*yt*finish"     call taskkill  /fi "windowtitle eq 管理员:  yt_FINISH*"
if exist  "%~sdp0\kill*yt*finish"    call taskkill  /fi "windowtitle eq 选择 管理员:  YT_FINISH*"




 
 
 
 
 rem call taskkill  /fi "windowtitle eq 管理员:  yt_FINISH*"
rem call taskkill  /fi "windowtitle eq 选择 管理员:  YT_FINISH*"

set for1_and_2=
 set yt-dlp_detect=
set last=
set lasv=
set war


rem check if there is yt-dlp without  "windowtitle eq 选择 管理员:  YT_

 for  /f "tokens=1,2* delims= "   %%a in (' tasklist /v /fi "imagename eq yt-dlp.exe"^|fi yt-dlp ') do (
 set yt-dlp_detect=1

set for1_and_2=1

)

 set yt-dlp_detect


REM TODO : NEED ALSO CHECK AND MAKE SURE THAT HOLDON.CMD IS NOT INTERRUPTED , 
 rem tasklist /v /fi "windowtitle eq 选择 管理员:  YT_HOLDON*"  |fi cmd &&

set acc_cmdline=


FOR %%x IN ("yt_holdon" "yt_downloading" "") do for %%y in  ("选择 管理员:  "  "选择 c:\windows\system32\cmd.exe - yt") do (

set dofor=1
if %%y=="选择 管理员:  "   if  %%x==""  set dofor=0
if %%y=="选择 c:\windows\system32\cmd.exe - yt"   if  %%x=="yt_holdon"  set dofor=0
if %%y=="选择 c:\windows\system32\cmd.exe - yt"   if  %%x=="yt_downloading"  set dofor=0



      >nul 2>nul set /a 3/dofor&&(
        call set acc_cmdline=%%acc_cmdline%%  "windowtitle eq %%~y%%~x*" 

      )



)




REm TODO   :   or also use     tasklist/v /fo:csv|findstr   /c  /l /i %acc_cmdline%



for /f "delims=" %%z in ( 'forwild2 %acc_cmdline%   '  )   do  (

echo z1 is %%z
        for  /f "tokens=1,2* delims= "   %%a in (' tasklist /v /fi %%z  ^|fi cmd ') do (
        
        
        set for1_and_2=1
        
        
        set last="%%a %%b %%c" 
        set last
        <nul call set/p=%%date%%,%%time%%,  >>%debugdev%
        
        set last >>%debugdev%
        echo;>>%debugdev%
        if defined last CALL set "last=%%last:"=%%"
        set last
        set lastb=%%b
        
        
        
        if not defined warnon[%%b] set warnon[%%b]=on&(
                call :tasay "%%last%%"

                )


        )
rem call timeout /t 3 /nobreak
)



:loop2




set acc_cmdline2=

FOR %%x IN ("yt_holdon" "yt_downloading" "") do for %%y in  ( "管理员:  "  "c:\windows\system32\cmd.exe - yt") do (

set dofor=1
if %%y=="管理员:  "   if  %%x==""  set dofor=0
if %%y=="c:\windows\system32\cmd.exe - yt"   if  %%x=="yt_holdon"  set dofor=0
if %%y=="c:\windows\system32\cmd.exe - yt"   if  %%x=="yt_downloading"  set dofor=0
      
      
      
      >nul 2>nul set /a 3/dofor&&(
        call set acc_cmdline2=%%acc_cmdline2%%  "windowtitle eq %%~y%%~x*" 

      )
)



rem @echo test if these downloads are RESUMED :  no '选择' before 管理员


set for2=


for /f "delims=" %%z in ( 'forwild2 %acc_cmdline2%   '  )   do     echo z2 is %%z&for  /f "tokens=1,2*  delims= "   %%a in (' tasklist /v /fi %%z  ^|fi cmd  ') do    (
            
            
            set for2=1
            
            
                    <nul call set/p=%%date%%,%%time%%,  >>%debugdev%
              set dofor >>%debugdev%
              set for2_cmdline >>%debugdev%
            
            set lasv=%%a %%b %%c
              set lasv >>%debugdev%
                 echo;>>%debugdev%
            if defined  warnon[%%b] echo "warnon[%%b] ---> UNDEF"&            set warnon[%%b]=
           

 
)

set acc_cmdline

set acc_cmdline2=

rem   if defined for1_and_2 goto :timeout     ---this is crucial ,  if  for1_and_2 is not defined , it means all download work is done or manually exited , so goto eof
if defined for1_and_2 (
echo %date% %time% defined for1_and_2>>%debugdev%
set /a ytg_to_limit=23 
echo set /a ytg_to_limit=23 >>%debugdev%
set /a ytg_to_limit >>%debugdev%
   echo;>>%debugdev%
goto :timeout
)



if defined for2 (
echo %date% %time%   defined for2  >>%debugdev%

set /a ytg_to_limit=23
echo set /a ytg_to_limit=23 >>%debugdev%
set /a ytg_to_limit >>%debugdev%
   echo;>>%debugdev%
goto :timeout
)





if not defined for1_and_2 echo for1_and_2 is NOTDEF
if not defined for2 echo for2 is NOTDEF





set  ytg_to_limit
>nul 2>nul set /a 3/ytg_to_limit||goto :exit





if not defined for1_and_2 if not defined for2 (
echo %date% %time%  not defined for1_and_2 if not defined for2  >>%debugdev%
set /a ytg_to_limit-=1
echo set /a ytg_to_limit-=1 >>%debugdev%
set /a ytg_to_limit >>%debugdev%
   echo;>>%debugdev%
goto :timeout
)




:exit
rem call :tasay   "leave  ytguard loop"
rem make sure ytguard.cmd is close here  , 
echo: >>%debugdev%
echo EXIT at %date% %time% >>%debugdev%
echo: ---------------------------------->>%debugdev%
echo: >>%debugdev%
echo: >>%debugdev%


goto :eof

:timeout
title YTG:%ytg_to_limit%
call timeout /t 5 /nobreak
goto :loop1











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