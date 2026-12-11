@echo off



goto :do

:help
Purpose :

Usage/format :



rem set arg1=youtube playlist url
rem set targettempdir= meaningful path
rem call :playlist_needdown
rem output saved in  item_missing




goto :eof


:help

        help


goto :eof


;https://www.youtube.com/playlist?list=PLeH4ngtDM7eG7i7xnCoRQyIyqjuDZS50q
;fn=87  Professor Adam M @ProfessorAdamMorgan Word 2016 Tutorial Playlist for Beginners - Ad Free Tutorials to P youtubeplaylist[PLeH4ngtDM7eG7i7xnCoRQyIyqjuDZS50q]
 
https://www.youtube.com/watch?v=UOaPNaM4odw;     Professor Adam Morgan @ProfessorAdamMorgan Word 2016 Tutorial Playlist for Beginners - Ad Free Tutorials to Practice Core Skills - Learn How To Pass Microsoft Office Specialist MOS Exam Testing Professor Ada @ProfessorAdamMorgan  ---- [UOaPNaM4odw][NA] Word 2016 - Tutorial for Beginners - How To Use Microsoft Office 365 - MS Document MOS Exam Playlist  
https://www.youtube.com/watch?v=lQGbuGr95p8; 



:DO

if /i "%~1"=="call"  call :%2 %3 %4 %5 %6 %7 %8 %9&goto :eof
 
if /i "%~1"=="help"  ( call heredoc %~dpnx0&goto :eof)



if not defined targettempdir set targettempdir=.\

if "%~1"=="" set arg1=https://www.youtube.com/playlist?list=PL_MUQnUyMkLEcCtvcXin9Na87jCsiAckG
if not "%~1"=="" set arg1=%*
call :playlist_needdown   



goto :eof

rem set arg1=youtube playlist url
rem set targettempdir= meaningful path
rem call :playlist_needdown
rem output saved in  item_missing
:playlist_needdown
call mycon309
rem yt-dlp --skip-download -I 1:1  --print "%%(playlist_count)s  %%(playlist_uploader).16s %%(playlist_uploader_id)s %%(playlist_title).66s youtubeplaylist[%%(playlist_id)s]" %arg1%

call :manglename "%arg1%"
set "mangle_arg1=%manglename%"
if not exist %targettempdir% md %targettempdir%
echo on
    if   exist "%targettempdir%\%mangle_arg1%.txt" goto :disp
rem call yt-dlp --skip-download -I 1:1  --print "%%(playlist_count)s  %%(playlist_uploader).16s %%(playlist_uploader_id)s %%(playlist_title).66s youtubeplaylist[%%(playlist_id)s]" %arg1% >"%targettempdir%\%mangle_arg1%.txt"
call echo yt-dlp --skip-download -I 1:1  --print "%%(playlist_count)s  %%(playlist_uploader).16s %%(playlist_uploader_id)s %%(playlist_title).66s youtubeplaylist[%%(playlist_id)s]" %arg1%|colorit
call yt-dlp --skip-download -I 1:1  --print ";%%%%(playlist_count)s  %%%%(playlist_uploader).16s %%%%(playlist_uploader_id)s %%%%(playlist_title).66s youtubeplaylist[%%%%(playlist_id)s]" %arg1% >>"%targettempdir%\%mangle_arg1%.txt"



	call head -n 4 "%targettempdir%\%mangle_arg1%.txt"

rem if you are using tee , you do not need 4 percent symbol. 
echo TEE:|colorit lightgreen
	 echo yt-dlp --skip-download --print "%%(original_url)s;     %%(playlist_uploader)s %%(playlist_uploader_id)s %%(playlist_title)s %%(uploader).13s %%(uploader_id)s  ---- [%%(id)s][%%(upload_date)s] %%(title)s  "  --flat-playlist         %%arg1%%^|tee -a "%targettempdir%\%mangle_arg1%.txt"|colorit lightgreen
	 call yt-dlp --skip-download --print "%%(original_url)s;     %%(playlist_uploader)s %%(playlist_uploader_id)s %%(playlist_title)s %%(uploader).13s %%(uploader_id)s  ---- [%%(id)s][%%(upload_date)s] %%(title)s  "  --flat-playlist         %%arg1%%|tee -a "%targettempdir%\%mangle_arg1%.txt"
	
	
	:disp
	echo in :disp
	echo call head -n 4 "%targettempdir%\%mangle_arg1%.txt"|colorit lightblue
	call head -n 4 "%targettempdir%\%mangle_arg1%.txt"
	
call setclear itemarr
set /a itemcc=0
		for  /f "tokens=1 delims=;"    %%a in (%targettempdir%\%mangle_arg1%.txt) do for  /f   "tokens=2 delims==" %%b in ("%%~a") do if "%%~b" neq "" (
		set /a itemcc+=1
					dir /b  %targettempdir%\*%%~b*.webm...  %targettempdir%\*%%~b*.mp4...   %targettempdir%\*%%~b*.mkv...|findstr  /i /r /v  /c:"\.f[0-9][0-9][0-9]\." &&(
					
					call set itemarr[%%itemcc%%]=on
					)
		
		
		)
		
set itemarr
set itemcc


:yttplaylist_findmissing
set item_missing=

	for /l %%a in ( 1 1 %itemcc%   ) do if not defined itemarr[%%a] (
	
	call set item_missing=%%item_missing%% -I %%a:%%a
	
	
	)

set item_missing


 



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