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



set clorfile=%~sdp0\input.txt
rem if not exist "%~sdpn0_transpose.txt" (



call vectranspose 7 > "%~sdpn0_transpose.txt"
 



rem in real usage , comment the follwing line:
set cdtemp=%cd%
call  :cdtt  "%~dp0"

call :tag1
rem in real usage , comment the follwing line:
call  :cdtt  "%cdtemp%"

goto :eof






:tag2
echo in :tag2
if not exist %cd%\youtubetemp md %cd%\youtubetemp

for /f "tokens=1* delims=:" %%a in ( %~sdpn0_transpose.txt) do (


    for /f "tokens=2 delims==" %%c in ("%%~b") do   call :if_exist_recursive  "%cd%\youtubetemp" *[%%c]*.mp4  *[%%c]*.webm     ||    (
    
    
    call echo %date%--- %%time%% downloading:   youtube %%~b >>"%cd%\!ytthislog.txt"
     rem ------------------
     rem in real usage , modify the follwing line into real download
     call echo youtube %%~b
      call echo; 2>%cd%\youtubetemp\placeholder[%%c].mp4
     timeout /t 9 /nobreak
   
    rem ------------------
      )
)
goto :eof





:if_exist_recursive      dir       *.fileext
echo in :if_exist_recursive   %1 %2
rem call  :if_not_exist_recursive dir       *.fileext &&


set ret=0

for /r "%~s1" %%a in (%~2) do if exist  "%%a" set ret=1&goto :__ifer_eof



:__ifer_eof
set ret
set /a 3/ret 2>nul 1>nul
goto :eof





:tag1
for /f "  tokens=1*  delims=:" %%a in ( %~sdpn0_transpose.txt) do (



    for /f "tokens=2 delims==" %%c in ("%%~b") do   if not exist  "%cd%\youtubetemp\*[%%c]*.mp4"   if not exist  "%cd%\youtubetemp\*[%%c]*.webm"   (
    call echo %date%--- %%time%% downloading:   youtube %%~b >>"%cd%\!ytthislog.txt"
    
     rem ------------------
     rem in real usage , modify the follwing line into real download
     call echo youtube %%~b
      call echo; 2>%cd%\youtubetemp\placeholder[%%c].mp4
     timeout /t 9 /nobreak
   
    rem ------------------
    
     
      ) else (echo already exist webm:%cd%\youtubetemp\placeholder[%%c].mp4 ) else echo already exist mp4 :%cd%\youtubetemp\placeholder[%%c].mp4

)
goto :eof



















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