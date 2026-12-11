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























:domove_without_forloop
:domove_implict
combine there 3:
attrib +h , ren *.* *.* , move
along with  the  if exist *X*  if exist *X*  if exist *X*  if exist *X*  if exist *X*  ... chain , 
goto :eof

 ren *.* *.*.canberenamed  can detect file being used , 



how to use ren without forloop to remove extension part ?
the answer is ren *.* *.


we want to EXCLUDE:
XXX XXX ZZZ YYY.temp.mp4
XXX XXX ZZZ YYY.mp4.part
XXX XXX ZZZ YYY.part-fragX  - XXX
XXX XXX ZZZ YYY.f???.*

how ever , we can control yt-dlp to add a given suffix , e.g. COPYTHIS as suffix to finished download filename part ,so 




:domove_without_forloop_diehard_way
:domove_diehard



 move .\targettempdir\*copythis.mp4.webm  .\
 move .\targettempdir\*copythis.mp4.mkv  .\
 move .\targettempdir\*copythis.mp4  .\



because the temp file for this will be : 

\*copythis.temp.mp4
\*copythis.mp4.part
\*copythis.part-frag*
\*copythis.f???.*

dont panic , think , because , if yt-dlp  does not difference its downloading from finished downloads , then it must add outer kw  , in the position of , such as start of the filename . we can still separate them , 







goto :eof









goto :eof













goto :eof















































:tasay



 start nircmdc qboxcom "%~3 %~4 %~5 %~6 %~7 %~8 %~9"  "%~nx0"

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