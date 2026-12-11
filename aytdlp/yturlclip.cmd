
@echo off
goto :do





goto :eof




:DO

if /i "%~1"=="call"  call :%2 %3 %4 %5 %6 %7 %8 %9&goto :eof
 
if /i "%~1"=="help"  ( call heredoc %~dpnx0&goto :eof)




set delimtemp=<%~sdp0\yt1temp.txt

set resolution=360
set morelang=,zh-hant


echo 2>%~sdpn0_temp.txt
call clip2txt %~sdpn0_temp.txt

set file=
set /p file=<%~sdpn0_temp.txt
rem type %~sdpn0_temp.txt|fi youtube||goto :eof
if not defined file echo file is not defined&goto :eof
rem   leave it ,  type %~sdpn0_temp.txt|findstr   /r /c:"[^ ][^ ]*[ ][ ]*[^ ][^ ]*"&&goto :eof


set file
for /f "tokens=2,3,4,5 delims=[]" %%a in ("%file%") do   (
echo a is %%a
echo b is %%b
echo c is %%d
echo d is %%d
set "file=%%~b"

)


 
 set file
call len len file  
 
  if %len% gtr 13 (


call set  "file=%%file:?=/%%"
call set  "file=%%file::=:%%"
rem call set  "file=%%file:?=/%%"


)

rem https??//spankbang.com/34u49/video/blond+hard

 
if %len% geq 10 if %len% leq 13 set file=https://www.youtube.com/watch?v=%file%


set file=%file:~0,5%:%file:~6%
set file
<nul set/p=%file%|clip



goto :eof

start  C:\Chrome\chrome.exe  "%file%"


goto :eof




