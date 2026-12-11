@echo off
title yt_downloading:yt.cmd %random%
  set yt_download_dir=v:\udc64x
if not exist %yt_download_dir%\noyt set yt=1


rem set yt_from_resume=yt
goto :do


Purpose :

Usage/format :

https://www.asdf.com/asdfasdf-asdfafsd/sddgagsagasdgsagasdgasdgdasgasgdasgasdg-%28MOON%29/video6855212

rem make sure  the clipboard content if contains space , only appears in  start and end. 
 rem type %~sdpn0_temp.txt|findstr   /r /c:"[^ ][^ ]*[ ][ ]*[^ ][^ ]*"&&(echo make sure  the clipboard content if contains space , only appears in  start and end. &goto :eof)
rem echo type %~sdpn0_temp.txt^|findstr /i /c:"http://" /c:"https://"
 rem if %len% gtr 13 type %~sdpn0_temp.txt |findstr /i /c:"http://" /c:"https://"||(echo:please prefix input  with "http://" or "https://"   &goto :eof)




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



 
:if %1 %2 %3 %4 %5

set ret=0
if %* set ret=1

set /a 3/ret 2>nul 1>nul
goto :eof

goto :eof
goto :eof

:help

        help


goto :eof
if /i "%~1"=="call"  call :%2 %3 %4 %5 %6 %7 %8 %9&goto :eof
 
if /i "%~1"=="help"  ( call heredoc %~dpnx0&goto :eof)


if defined yt_filevar set "yt_filevar=%yt_filevar:*srt =%"
if defined yt_filevar set "yt_filevar=%yt_filevar:*force =%"
if defined yt_filevar set "yt_filevar=%yt_filevar:*audioonly =%"
if defined yt_filevar set "yt_filevar=%yt_filevar:*jpgonly =%"
if defined yt_filevar set "yt_filevar=%yt_filevar:*mark =%"
:DO
 
rem set yt_filevar=%*
   echo   set yt_filevar=%*
   
   set "arg1=%~1"
   set "arg2=%~2"
   rem set arg|colorit green
   
 rem call echo call set yt_filevar=%%*
  set yt_filevar=%*
 set yt_filevar
 rem timeout /t 200
if not defined yt_filevar goto :eof
set "yt_filevar=%yt_filevar:"=%"
rem set "yt_filevar=%yt_filevar:,=%"
if not defined yt_filevar goto :eof
if "%yt_filevar%"==""  goto :eof
if "%yt_filevar%"==""  goto :eof
set yt_filevar

rem if defined yt_filevar set "yt_filevar=%yt_filevar:*http=http%"
set yt_filevar
 rem cmd
 
call :findstr yt_filevar shorts /video &&set yt_short=2 yt.cmd
 
  call :findstr yt_filevar playlist @  &&set yt_playlist=2 yt.cmd
if not defined len call len len yt_filevar  
  rem if %len% gtr 13 call :findstr yt_filevar youtube&&  set yt_youtube=1
  rem if %len% gtr 13 call :findstr yt_filevar youtu.be&&  set yt_youtube=1


if %len% geq 10 if %len% leq 13 if /i not "%~1"=="r"  if /i not "%~1"=="resume"  set postfix_ad=ytad


  set resolution=360






call cdtt %yt_download_dir%
set yt_filevar
echo start /low /min youtube1 "%yt_filevar%"
title yt_downloading:yt.cmd %random%yt.cmd - after %random%
 
 
   rem start /low /min youtube1 "%yt_filevar%"
     start /low /min youtube1 "%yt_filevar%"
    rem call  youtube1 "%%yt_filevar%%"  
   rem call  youtube1 "%%yt_filevar%%"  --- this will close that window , if '  if not exist  %yt_download_dir%\yt_test exit' is perserved , 

  if not exist  %yt_download_dir%\yt_test exit
goto :eof
goto :eof






















 