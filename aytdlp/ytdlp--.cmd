@echo off



goto :do


Purpose :

Usage/format :








goto :eof


:help

        ytdlp download/srt/jpg/print  youtube_url/youtube_playlist_url/
yt-dlp --skip-download --print "%(playlist_uploader)s%(playlist_uploader_id)s ---- %(playlist_title)s" 

goto :eof
:DO

if /i "%~1"=="call"  call :%2 %3 %4 %5 %6 %7 %8 %9&goto :eof
 
if /i "%~1"==""  ( call heredoc %~dpnx0&goto :eof)
if /i "%~1"=="help"  ( call heredoc %~dpnx0&goto :eof)






set ytcmdlineadd= --cookies  C:\Users\sun\ytdlp\cookies.txt
set ytcmdlineadd=  
rem set doreal=1
if not defined mycondaprepare call mycondaprepare
if not defined resolution set resolution=360
set  ytdlp_cmdline_add=--playlist-start 1 --playlist-end 100
set  ytdlp_cmdline_add2=--list-subs
set  ytdlp_cmdline_add|colorit green


set ytdlp_cmdline=%*

if not defined ytdlp_cmdline echo NOT DEFINED YTDLP_CMDLINE&goto :eof

rem clear all the flags of the past , 
set yt_reserved_kws=download srt jpg print  yt_playlistlistsubs
for %%a in ( %yt_reserved_kws% sw1 sw2 sw3 sw4    )  do set %%a=


rem set the flags,  
set ytdlp_cmdline|findstr /i /c:playlist&&set yt_playlist=1



set "ytdlp_cmdline1=%ytdlp_cmdline:*download =%"
if not defined ytdlp_cmdline1 set ytdlp_cmdline&goto :eof
if "%ytdlp_cmdline%" neq "%ytdlp_cmdline1%"  set /a download=1  
set "ytdlp_cmdline2=%ytdlp_cmdline:*srt =%"
if not defined ytdlp_cmdline2 set ytdlp_cmdline&goto :eof
if "%ytdlp_cmdline%" neq "%ytdlp_cmdline2%"  set /a srt=1  
set "ytdlp_cmdline3=%ytdlp_cmdline:*jpg =%"
if not defined ytdlp_cmdline3 set ytdlp_cmdline&goto :eof
if "%ytdlp_cmdline%" neq "%ytdlp_cmdline3%" set /a jpg=1  



set "ytdlp_cmdline4=%ytdlp_cmdline:*print =%"
if not defined ytdlp_cmdline4 set ytdlp_cmdline&goto :eof
if "%ytdlp_cmdline%" neq "%ytdlp_cmdline4%" set /a print=1  

set "ytdlp_cmdline5=%ytdlp_cmdline:*listsubs =%"
if not defined ytdlp_cmdline5 set ytdlp_cmdline&goto :eof
if "%ytdlp_cmdline%" neq "%ytdlp_cmdline5%" set /a listsubs=1  
rem set the fields according to the flags , 
set sw1=--skip-download
if defined download set sw1=
if defined jpg set  sw2=--write-thumbnail
if defined srt set  sw3= --write-subs --write-auto-subs  
if defined print (set  sw4=--print) else set sw4=-o
if defined listsubs set sw5=--list-subs



for %%a in (%yt_reserved_kws%) do call set "ytdlp_cmdline=%%ytdlp_cmdline:*%%a =%%"



echo  ytdlp_cmdline=%ytdlp_cmdline%



set 3rdsite=
  echo:%ytdlp_cmdline%|findstr /i /l /c:youtube /c:youtu.be||set 3rdsite=1


for %%a in (%yt_reserved_kws% sw1 sw2 sw3 sw4) do set %%a

if not exist .\youtubetemp md .\youtubetemp
set target_location=".\youtubetemp\%%(uploader)s --- [%%(upload_date)s]  %%(title)s [%resolution%][%%(original_url)s][ytdlp].mp4"
if defined 3rdsite set 3rdsite|colorit
if defined 3rdsite  set target_location=".\youtubetemp\3rdsite---%%(uploader).15s %%(title).44s [%resolution%][%%(original_url).55s][ytdlp].mp4"
set langpool=en,zh-Hans,zh-Hant
if not defined lang set lang=en
set ytdlp_fullcmdline=yt-dlp %sw1%   %sw2%   %sw3%    %sw5% --sub-lang %lang%  -v -f "bv*[height<=%resolution%]   [ext=mp4]+ba"  --no-mtime -N 1 %sw4%    %target_location%   %ytcmdlineadd% %ytdlp_cmdline%

rem if defined print if defined yt_playlist set ytdlp_fullcmdline=yt-dlp %sw1%  yt-dlp --get-title --playlist-title %ytdlp_cmdline%
set ytdlp_fullcmdline|colorit blue

if defined doreal (
timeout /t 3
%ytdlp_fullcmdline%
) else echo set doreal=1 to do the real run ,
goto :eof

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