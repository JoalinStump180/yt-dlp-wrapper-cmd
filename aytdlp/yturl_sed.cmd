@echo off&goto :do


todo : filter out , in the result , the "https://www.youtube.com/" etc that does not have  an ID.    
             for general use , '.*=\([A-Za-z_0-9\-]\{11\}\).*' is enough for this . 









:DO


if "%~1"=="backup" echo copy %~sdpnx0 %~sdpnx0.backup&( 
copy "%~dpnx0.backup" "%~dpnx0.backup2"
copy "%~dpnx0" "%~dpnx0.backup"
goto :eof

)


set full=
for %%a in (%*) do if "%%~a"=="full" set "full=;          &"


if "%~1"=="" echo use '  type your_yturlwithtext_txt.txt^| %~n0 arg1:urlidonly2/urlidonly/urlonly/plidonly/plonly   [optional arg2: full]     '  to extract the corresponding http string for each line in input file.      '
if "%~1"=="" echo             [optional arg2: full]  ---- to control display the original line , or not .
if "%~1"=="" echo             for 'urlonly' the result also include playlists : you can use findstr /l /c:playlist /c:@ /v to filter out the playlist urls , 
if "%~1"=="" echo              'urlonly2'   is to identify a youtube video id that without the http:// or https://
if "%~1"=="idonly" echo use "urlidonly" instead &goto :eof



if "%~1"=="urlidonly2" sed  -ne "    s/.*=\([A-Za-z_0-9\-]\{11\}\).*/\1%full%/;   tpeof ;  ; s/.*\([A-Za-z_0-9\-\@]\{11\}\).*/\1;        SECOND&/;    tpeof ;   beof        :peof  ;p ; :eof"
if "%~1"=="urlidonly" sed  -ne "    s/.*\b\([A-Za-z_0-9\-]\{11\}\)\b.*/\1      %full%/;   tpeof ;  ;  ;   beof        :peof  ;p ; :eof"



if "%~1"=="urlidtest" sed  -ne "    s/.*=\([A-Za-z_0-9\-]\{11\}\).*/\1%full%/;   tpeof ;  ; s/.*\([A-Za-z_0-9\-\@]\{11\}\).*/\1/;    tpeof ;   beof        :peof                 ;p ; :eof"




rem /.*watch.*/ tpeof 
rem use findstr /l /c:playlist /c:@ /v to filter out the playlist urls , 
if "%~1"=="urlonly" sed  -ne "    s/.*\(https\{0,1\}:[^ :;""]*\).*/\1%full%/; ;       tpeof ;  ;   beof        :peof  ;p ; :eof"
rem ;https://www.youtube.com/playlist?list=PLxIHUhMHF8okwhq8poRuiHBChWjkVUHLL
if "%~1"=="plidonly" sed  -ne "    s/.*=\(PL[^ :;""]*\)/\1%full%/;   tpeof ;     beof        :peof  ;p ; :eof"
if "%~1"=="plonly" sed  -ne "    s/.*\(https\{0,1\}:[^ :;""]*\).*/\1%full%/; ;           /@\|playlist/ tpeof ;  ;   beof        :peof  ;p ; :eof"




rem wrong if "%~1"=="urlonly" sed  -ne "    s/.*\(http:[^ ]*\).*/\1/; ;  tpeof ;  ;   beof        :peof  ;p ; :eof"




rem [:; ""]

goto :eof
/v
set youtube_cmd_path=
for %%a in (youtube.cmd) do set youtube_cmd_path=%%~dp$path:a

findstr /l  /g:"%~1" "%youtube_cmd_path%\youtube_history_log2.txt" 









goto :eof

right :
sed  -ne "    s/.*=\([A-Za-z_0-9\-]\{11\}\).*/\1;          &/;   tpeof ;  ; s/.*\([A-Za-z_0-9\-\@]\{11\}\).*/\1;        SECOND&/;    tpeof ;   beof        :peof  ;p ; :eof"
sed  -ne "    s/[a-z:./?=]\{5\}\([A-Za-z_0-9\-\@]\{11,\}\).*/\1;&/;   tpeof ;  ; s/.*\([A-Za-z_0-9\-\@]\{11,\}\).*/\1;&/;    tpeof ;          :peof  ;p "

sed  -e "    s/.*\[\([A-Za-z_0-9\-]\{11,\}\)\].*/\1;&/        "
sed  -e "    s/.*\[\([A-Za-z_0-9\-]\{11,\}\)\].*/\1;&/        "


half right:
sed  -ne "    s/=\([A-Za-z_0-9\-]\{11\}\).*/\1;          &/;   tpeof ;  ; s/.*\([A-Za-z_0-9\-\@]\{11\}\).*/\1;        SECOND&/;    tpeof ;   beof        :peof  ;p ; :eof"
rem https://www.youtube.com/watch?vulMqgIP7BfQ;          =ulMqgIP7BfQ;NA;   ¡õs¡õs¡õh¡õf @ChanChanTalk ¡õs¡õs¡õh¡õf - Videos NA NA  ---- [ulMqgIP7BfQ][upload_dateNA] ?¡õ¡õ¡õ?¡õ¡õ?¡õ¡õ¡õ¡õ¡õ¡õ?¡õ¡õ?¡õ¡õ?¡õ¡õX¡õ¡õ¡õ¡õ??