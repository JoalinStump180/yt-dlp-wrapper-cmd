 echo off
 chcp 65001
  set yt_download_dir=v:\udc64x
 set Harley-Raine= QUICK BROWN FOX JUMPS OVER THE LAZY DOGQUICK BROWN FOX JUMPS OVER THE LAZY DOG
REM resolution and len should not be defined !
for %%A in (resolution len ) do set %%A=
goto :do




:DO

cls

 






 
set yt2=1
set yt=1
set yt2.cmd=1
set yt.cmd=1
rem swall /c
 
if /i "%~1"=="call"  call :%2 %3 %4 %5 %6 %7 %8 %9&goto :eof
 
if /i "%~1"=="help"  ( call heredoc %~dpnx0&goto :eof)


 
set resolution=360
 

set yt_filevar=

 
 call pfix<nul

  call Clip2Txt %pfixtemp%
  rem we can use a %date%_%time% 's space and colon into underline char , as pfixtemp !
  set /p yt_filevar=<%pfixtemp%
title yt_downloading:yt2.cmd %yt_filevar%
if defined yt_filevar set "yt_filevar=%yt_filevar:"=%"
if defined yt_filevar set "yt_filevar=%yt_filevar:,=%"
rem if defined yt_filevar set "yt_filevar=%yt_filevar::=%"
if defined yt_filevar set "yt_filevar=%yt_filevar:/?=//%"
if defined yt_filevar set "yt_filevar=%yt_filevar:?&=&%"
set yt_filevar
 
if not defined yt_filevar goto :eof
 
call len len yt_filevar  
 
call :findstr yt_filevar shorts && set /a resolution=720
  call :findstr yt_filevar playlist @  &&set yt_playlist=2 yt2.cmd
 
 
 for %%a in (  yt_youtube   m5   3rdsite ) do set %%a=
 
 
  if %len% gtr 33 call :findstr yt_filevar youtube|| call :findstr yt_filevar youtu.be||  (
 set m5=1
 set m6=1
 set 3rdsite=1
 ) 
 
   if %len% gtr 33 call :findstr yt_filevar youtube|| call :findstr yt_filevar youtu.be|| if /i not "%~1"=="r"  if /i not "%~1"=="resume"  (
  set m5=1
 set 3rdsite=1
 ) 
if %len% geq 10 if %len% leq 13 set postfix_ad=ytad
if not defined resolution set resolution=360

 
 
 
 
    for /f  "delims=" %%a in ("%yt_filevar%")   do echo YT2.CMD op on : "%%~a"
  for /f  "delims=" %%z in ("%yt_filevar%")   do  if not exist  %yt_download_dir%\yt2   if   exist  %yt_download_dir%\yttlist (start /low /min yttplaylist "%%~z") else if exist   %yt_download_dir%\srt (
  start /low /min yt srt "%%~z"
  
  ) else (
 
     start /low /min    youtube1.cmd " srt desc %yt_filevar%"
 )
  set yt_filevar
 rem if in the above you use 'start   /low       ' exit
   rem exit
     exit
 
goto :eof







rem if defined yt_filevar set "yt_filevar=%yt_filevar:"=%"











:help

purpose : download by the youtube url on clipboard

Usage:
1.  fix  a calc.exe shortcut on start menu , 

2.      modify it to : 
        target : C:\Windows\System32\cmd.exe /c start yt2.cmd "%date%%time%"
       start dir :  C:\Windows
       shortcut key :  Ctrl Alt +A
       
       
 Explanation :     the  "%date%%time%"  on the command line above is crucial . 
        without the "%date%%time%"    when you press Ctrl Alt +A  for the 2nd time 
        and if the previous download windows is still working
        
        ,  explorer . exe         will think  it is the same app , 
        so the 2nd downloadl session will not start. 

2' other refs

          C:\Windows\System32\cmd.exe /c start calc
           C:\Windows\System32\cmd.exe /c call C:\users0\my\yt2.cmd
            will both be OK .

            C:\Windows\System32\cmd.exe /c start C:\users0\my\yt2.cmd  
            will NOT be ok .
              because yt2.cmd will run to goto :eof , but will not close itself's window. 




goto :eof

:tasay
 nircmdc qboxcom "%~1 "  "YT2.CMD" 
 
goto :eof



:findstr

rem    echo in :findstr %*

set hit=0
if "%~2"==""  echo params 2 is empty&goto :findstr_end
if "%~1"==""  echo params 1 is empty&goto :findstr_end
if not defined %1 echo %1 has empty val &goto :findstr_end

call set "input=%%%1%%"
     
REM assert there is no double quote in this input , 

  for %%a in ( %*               )  do     (
call set "comp1=%%input:*%%~a=this%%"
call set "comp2=%%input:*%%~a=that%%"


call :if "%%comp1%%" neq "%%comp2%%" &&(set hit=1&goto :findstr_end)
)


:findstr_end
rem  >nul 2>nul set /a 3/hit&&echo Findstr1 %* - SUCCESS
rem >nul 2>nul set /a 3/hit||echo Findstr1 %* - FAIL

>nul 2>nul set /a 3/hit
goto :eof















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
set manglename=
set "input=%~1"
if defined input set "input=%input:"=_%"
rem if not exist "%input%" set manglename=&goto :eof
if defined input set "input=%input::=_%"
if defined input set "input=%input: =_%"
if defined input set "input=%input:\=_%"
if defined input set "input=%input:/=_%"
if defined input set "input=%input:+=_%"
if defined input set "input=%input:-=_%"

if defined input set "input=%input:<=_%"
if defined input set "input=%input:>=_%"
if defined input set "input=%input:?=_%"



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
