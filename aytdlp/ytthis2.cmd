@echo off
title yt_downloading:
goto :do


Purpose :

Usage/format :








goto :eof


:help

        help


goto :eof


:manglename

set input=%~1
if not exist "%input%" set manglename=&goto :eof
set input=%input::=_%
set input=%input: =_%
set input=%input:\=+%
set input=%input:/=+%
set mangledpnx=%input%

goto :eof
:DO

if /i "%~1"=="call"  call :%2 %3 %4 %5 %6 %7 %8 %9&goto :eof
 
if /i "%~1"=="help"  ( call heredoc %~dpnx0&goto :eof)



REM todo  :  read presetted configs , such as  resolution  ,  for the targetdir from     "%cd%\%~n0_present.txt"


if not exist "%cd%\%~n0_present.txt"   ( echo:;read presetted configs , such as  default resolution  for this batch download,>>"%cd%\%~n0_present.txt"
echo:;resolution 360>>"%cd%\%~n0_present.txt"
)
echo :  read presetted configs , such as  default resolution  for this batch download,
echo   from     "%cd%\%~n0_present.txt"




for   /f "tokens=1* delims== "   %%a in (%cd%\%~n0_present.txt) do ( set %%a=%%b
set %%a
)


rem "%cd%\!ytthislog.txt" is the final log location . 

echo;++++++++++++++++++++++++++++++++++++>>"%cd%\!ytthislog.txt"
echo;ytthis2 started at :%date% %time% >>"%cd%\!ytthislog.txt"


rem in real usage , set clorfile to  input txt that contains the youtube address you want to grab:
call :manglename    "%cd%\%~n0_input.txt"


rem should also save the size of   "%cd%\%~n0_input.txt" in to log ,  to monitor if the size is changed from last time . 

<nul set/p=ytthis2 srctxt at :%cd%\%~n0_input.txt;>>"%cd%\!ytthislog.txt"

for %%a in ("%cd%\%~n0_input.txt") do echo SIZE:%%~za>>"%cd%\!ytthislog.txt"


echo;ytthis2 mangledpnx at :%mangledpnx%>>"%cd%\!ytthislog.txt"




rem clorfile  is the input file for vectranspose.cmd
rem transpose  is the output file for vectranspose.cmd
set clorfile="%cd%\%~n0_input.txt"
set transpose=%~sdp0\%mangledpnx%_transpose.txt
if not exist "%transpose%" call vectranspose 500 >"%transpose%"


rem  for %%a in  ("%clorfile%") do for %%b in ("%transpose%") do if "%%~ta" gtr "%%~tb"  call vectranspose 500 >"%transpose%"


 echo;ytthis2 mangledpnx_transpose at :%transpose%>>"%cd%\!ytthislog.txt"
for %%a in ("%transpose%") do echo SIZE:%%~za>>"%cd%\!ytthislog.txt"


rem in real usage , comment the follwing line:
rem set cdtemp=%cd%
rem call  :cdtt  "%~dp0"



call :tag2
rem in real usage , comment the follwing line:
rem call  :cdtt  "%cdtemp%"

goto :eof








transpose file singleline format:


1002:"https://www.youtube.com/watch?v=UdwRwdLvfMI"
1502:"https://www.youtube.com/watch?v=EgDyyNhLrbY"
2002:"https://www.youtube.com/watch?v=VrXTY3atCZE"
3:"https://www.youtube.com/watch?v=AfrnYS5S8VE&amp;t=26s"


calculate set1 - set 2 

Y:\udc64x>findstr /v /g:2.txt   1.txt

for /f "delims=" %%h in (%transpose%) do for /f "tokens=1* delims=:" %%a in ("%%h") do (


    for /f "tokens=2 delims==&" %%c in ("%%~b") do   call :if_exist_recursive1  "%cd%\youtubetemp;Y:\udc64x\新建文件夹\YMP4.12.2\youtube_lnotes\2blackpenredpen" *%%c]*.mp4  *%%c]*.webm  2>nul 1>nul   &&(

echo:%%h>>"%transpose%.done.txt"
)
)


:transposetemp
echo :transposetemp %*

if not exist %cd%\youtubetemp md %cd%\youtubetemp


REM todo :should add logic to stop when all target file is present , and no download is happening .
Rem or using findstr set1-set2 logic. 
REM or create a stand-alone bat to determine the non-present target files. ,
if not exist "%transpose%.temp.txt" echo: 2>"%transpose%.temp.txt"
if not exist "%transpose%.done.txt" echo: 2>"%transpose%.done.txt"



REM  as long as %transpose%.done.txt   does not contains  lines like "1: " "2"  
rem         %transpose%.done.txt CAN HAVE lines in  augumented form , 
rem             form in transpose.txt:"lineno:yturl";;;comments , 
rem            augumented form :"lineno:yturl";;;comments , 
call findstr /v /x  /g:%transpose%.done.txt %transpose%>%transpose%.temp.txt


dir %transpose%.temp.txt
echo type %transpose%.temp.txt 
type %transpose%.temp.txt 
goto :eof


C:\Users\Administrator>for %a in ("gttp://a/b/c/d/efsdafds") do echo %~na

C:\Users\Administrator>echo efsdafds
efsdafds



:tag2
echo in :tag2 %*
call :transposetemp



type %transpose%.temp.txt 

REM TODO :  need parse shorts url : 1:"https://www.youtube.com/shorts/65CSMs8G0bM"


for /f "delims=" %%h in (%transpose%.temp.txt) do  for /f "tokens=1* delims=:" %%a in ("%%h") do (


echo  in :tag2 outerfor


    rem b is the full url  ,
    set innerdone=0
    for /f "tokens=1,2 delims==&" %%x in ("%%~b") do  ( 
        echo x is "%%x"
    echo y is "%%y"
    
     REM outer used h   a    b
    rem  inner for use  x  y
    
    
    echo  in :tag2 INNERFOR
    set  "pa=%%x"
    set  "pb=%%y"
    set  "pc=%%~nxx"
    
    set /a innerdone+=1
    )
    
    
    if defined  pb call set "pcheckpoint=%%pb%%"
    if not defined pb for %%x  in ("%%~b")  do call set "pcheckpoint=%%pc%%"
    set pcheckpoint
    
    

    REM   if  defined pcheckpoint
    if  defined pcheckpoint  call :if_exist_recursive1  "%cd%\youtubetemp;Y:\udc64x\新建文件夹\YMP4.12.2\youtube_lnotes\2blackpenredpen" *%%pcheckpoint%%]*.mp4  *%%pcheckpoint%%]*.webm   %%pcheckpoint%%]*.mkv  ||    (
    
    echo DOWNLOADING call  youtube %%~b
    call youtube.cmd %%~b
    
    REM  date time need call echo. 
    rem S:%%transpose%%
     
     
     
     
     )  else      echo:%%h>>"%transpose%.err.txt"
     
     
     REM verify if it is successfully downloaded . 
            call :if_exist_recursive1  "%cd%\youtubetemp;Y:\udc64x\新建文件夹\YMP4.12.2\youtube_lnotes\2blackpenredpen" *%%pcheckpoint%%]*.mp4  *%%pcheckpoint%%]*.webm  %%pcheckpoint%%]*.mkv    &&(
          
          REM todo can use ifer_output var here , 
          
            call  echo %%date%%,%%time%%  D: %%a:%%~b;;;O:"%%ifer_output%%">>"%cd%\!ytthislog.txt"
           call echo:%%h>>"%transpose%.done.txt"
           call echo:%%h;;;"%%ifer_output%%">>"%transpose%.done.txt"
         
         )
         rem end  call :if_exist_recursive1
         
     rem ------------------
     rem in real usage , modify the follwing line into real download
     rem call echo youtube %%~b
      rem call echo; 2>%cd%\youtubetemp\placeholder[%%c].mp4
     rem timeout /t 9 /nobreak
   
    rem ------------------
      
      
      rem if not defined pb 
      
      rem  if  it is not in the format of  'youtube.com/?v=fASFASDFASFDA'
      rem >nul 2>nul set /a 3/innerdone||(       set damn=                                       )
      
)
 rem end  c outer for


goto :eof






:if_exist_recursive_singledir  dir       *.fileext

rem in general case  , if_exist_recursive_singledir and if_exist_recursive1  cannot share a ret val. 
set ret=0


for /r "%~1" %%a in (%~2 %~3 %~4 %~5) do if exist  "%%a" set ret=1&set "ifer_output=%%~a"&goto :if_exist_recursive_singledir_eof

 :if_exist_recursive_singledir_eof
set ret
set /a 3/ret 2>nul 1>nul
goto :eof


:if_exist_recursive1      "dirvec_sdpnx_sepbysemicolon"       *.fileext
:if_exist_recursive_vec  
set ifer_output=
echo in :if_exist_recursive   %1 %2
rem call  :if_not_exist_recursive dir       *.fileext &&


set ret=0


set __arg1=%~1

REM assume %%a is already in sdpnx format , no need to use %%~sa
 for %%a in ("%__arg1:;=" "%")  do  call :if_exist_recursive_singledir  "%%~a" %~2 %~3 %~4 %~5&&goto :if_exist_recursive_vec_eof

rem for /r "%~s1" %%a in (%~2 %~3 %~4 %~5) do if exist  "%%a" set ret=1&goto :__ifer_eof






:if_exist_recursive_vec_eof
set ret
set /a 3/ret 2>nul 1>nul
goto :eof





:tag1
for /f "  tokens=1*  delims=:" %%a in (%transpose%) do (

rem %%~b is https://www.youtube.com/watch?v=AAAAABBBBBB
rem %%c will be AAAAABBBBBB

    for /f "tokens=2 delims==" %%c in ("%%~b") do   if not exist  "%cd%\youtubetemp\*%%c]*.mp4"   if not exist  "%cd%\youtubetemp\*%%c]*.webm"   (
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





:manglename

set input=%~1
if not exist "%input%" set manglename=&goto :eof
set input=%input::=_%
set input=%input: =_%
set input=%input:\=+%
set input=%input:/=+%
set mangledpnx=%input%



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