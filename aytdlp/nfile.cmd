@echo off&set app_cmdline=&goto :do




:DO
 
set percentstar=%*
 set app_cmdline=
if not defined percentstar goto :eof
set "percentstar=%percentstar:"=$DQ%"
call :final_nfile %%percentstar%%
echo;
echo;
set nparams
set app_cmdline
goto :eof


:final_nfile
echo in :NFILE.CMD:nfile %percentstar%
 set "nfile_cmdline=%percentstar%"
set app_cmdline=
set app_cmdline
 set nfile_cmdline
if not defined nparams echo NFILE: nparams is not defined , &goto :eof

set nfile=
set nid=0
  call setclear nfile[
set ndo=0



:nfile
set nnfile=
set /a nid+=1
  
 
 REM for /f  DO support   double quote in nfile_cmdline
 
 
 for /f "tokens=1* delims= "  %%a  in ("%nfile_cmdline%")        do  set "ctok=%%a"
 set ctok
 
 
 
 
  if not defined ctok (
   echo   empty params , 
  echo    if your are meaning  'en *345*.mp4'  or   'en 345*.mp4'   'en *.mp4'   , use  'en  99   *345*.mp4'  instead
  echo due to the dirty but fast fix . 
  goto :eof1
 )
 

  set  /a nnfile=%ctok%||goto :eof1
 set /a nfile[%nid%]=nnfile
  
    
    REM define the bail out policy , - and this policy must be practised when ctok is not eaten , 
    if "%nnfile%" neq  "%ctok%"  echo %ctok%  is NAN &goto :eof1
    
    
        
        
 
     
     rem call :ctok_is_int 



      rem //eat ctok from nfile_cmdline
        if not defined ctok echo not defined ctok
       if not defined nfile_cmdline echo not defined nfile_cmdline
        for /f "tokens=1* delims= "  %%a  in ("%nfile_cmdline%")    do    set "nfile_cmdline=%%b"
 
     
     )
     set nfile_cmdline
      if %nid% lss %nparams%  goto :nfile
 
 
 
 rem  do nid times , and bail out , 
 
 
 
 
 
 :eof1
 rem rem define all your aliasing policy here, 
 
 set /a nfile=nfile[1]
echo  NFILE :%nfile%
 
 rem chomp the spacechar
 for /f  "tokens=* delims= "    %%a in  ("%nfile_cmdline%") do   set "app_cmdline=%%a"
 set app_cmdline
 if not defined app_cmdline goto :eof
 set app_cmdline=%app_cmdline:$dq="%
 rem no success , 
 rem >nul 2>nul set /a 3/ndo||set nfile=0& echo nfile is set to default val '0'
 
 :final_nfile_END
 
 
 goto :eof
 

     :ctok_is_int - use nnfile and ctok is the same , 
        set ret=1
     if  %nnfile%  lss 0  (
set ret=0
     
     
     set nnfile
      echo nnfile must be geq 1  ,
      rem shift

      
      )  else (
set /a ndo+=1

 )
 >nul 2>nul set /a 3/ret
 goto :eof
























todo :need special treatment to deal with when %* contains = symbol, 

something is wrong with this version 

C:\Users\Administrator>nfile 1 -2 3 4 5 6 7 8  eng=gh
in :nfile 1 -2 3 4 5 6 7 8  eng=gh
环境变量 app_cmdline 没有定义
nnfile=-2
nnfile must be geq 1  ,
nfile=1
nfile[1]=1
nfile[2]=-2
nfile[3]=3
nfile_cmdline=4 5 6 7 8  eng=gh


nparams=2
app_cmdline=4 5 6 7 8  eng=gh



but   app_cmdline=3  4 5 6 7 8  eng=gh             is expected , 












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