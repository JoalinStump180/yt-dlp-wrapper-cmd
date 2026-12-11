@echo off 
title yt_downloading:

chcp 65001 1>nul 2>nul

 set /a pagelinefull=64
 rem 
 rem 
 rem 
 rem 
 rem 
 
 
 
 rem 64 for sc1.exe
 rem 49 for prince pdf generator , 
 
 goto :do
 
 
      todo : 
      step1
      need a complete re-write using sed :    for the fid banner , in each page , ----need to : for each single file , add lineno and apply sed using the  ":a N; $!ba" trick to write the banner,  
      step2:
      HOW TO PAD EACH FILE :      using sed to count each file 's lineno again  , use sed,  ; and after , prefix the page/s of each file to the result table of step1:
      
      rem     :a N; $!ba          s/(.*\n){65}/\&/g  ;      :t      s/.*/&\n/;     
      step3: 
     discrete  integrate the page count info of each file  from step2:    , prefix result to the result table of step2
  
 
  
 
  
 
 
 
REM todo :STEP 1. STEP 2 . should be optimized into one step. 
3. print out the total and each file'size. 
fsdf


:varname comments : 

all var is integer. 

1. pageline : int
2. pagelinefull : int
	- it is the total line on each pdf page exported by your fav text editor, SciTe,  notepad++, vi  , emacs, etc


# /*------------------------------------------------------------------------------------*/
# /* fid=2 : loctotal=680 : c:\users0\uss\\kaka.bat:, ,curr_lig:end_lig:currloc:currend:
# /* page15:15:12:12:
# /*--------------------------------------------------------------------------------*/

the above banner for each page watermarked by TOWN , take up 4 lines = pagelinefull - pageline


call inpath echo 2>nul 1>nul
@rem myerrorlevel =0 means *successfully* found a find called 'echo' in 1 or more dirs in $path
set /a 0/myerrorlevel 2>nul ||(@echo there is a extension-less file 'echo' in 1 or more dirs in $path, that may cause problems 
 tip : you can use 'myren' command to rename it into other name than 'echo'
 goto :eof
)


:usage
@echo Town : Ones's Own  Type command. 
@echo Purpose : 
@echo simulate 'findstr /n .* *.cpp *.cc *.hpp' and with watermark on each page. 

  @echo _  
  @echo _
@echo Usage : 
@echo   %~n0 [target dir] *.cpp *.h ... *.ext7:max
@echo 			display watermarked text
@echo   %~n0 [target dir] *.cpp *.h ... *.ext7:max ^>output.txt
@echo 			redir output to a disk file. 

echo;
echo; set forrsw to any no empty val to enable recursive travel target dirs
echo;
@echo 5 other files is needed : 
@echo dirline.cmd
@echo dirfull.cmd
@echo forwild.cmd

@echo findstr.exe





  @echo _



  
  
goto :eof

jcx conclusion:
1. in for loop, there is @call echo, call echo , but not call @echo - it will output nothing. 
2. in for /f "delims= [foo] tokens=  [ bar] "
	bar could be 1*, but could not be 1, 2*

some times:
@rem was unexpected at this time.


        @rem set /a dummy=5/lineres 2>nul 1>nul ||@echo JCX WATERMARK
        @rem setlocal enabledelayedexpansion
        @
        @rem echo:!line!:!content!
        @rem endlocal


  
  
   :singlecount
 @rem usage : call :singlecount fullpathfilename lines_of_file
 
 
 if  _%1==_ @echo 0% : 1st params should not be empty. bail out. 
set line=0
set lineres=0

if not defined filetotalline set filetotalline=0
@rem this %2 could be used as global file id number. 

for /f "delims=: tokens=1,2*" %%a in ('type "%~dpsnx1"') do (
set /a line+=1
)
set /a filetotalline=line
if x%2 neq x set /a %2=filetotalline



goto :eof
  
  
:pageinfo

           set /a globalpage=pagelinespend / pagelinefull
          set /a globalres=pagelinespend %% pagelinefull
     set /a 3/globalres 2>nul 1>nul&&(set /a globalpage+=1
     set /a pagelineremain=globalpage*pagelinefull-pagelinespend
     )
        set /a 3/globalres 2>nul 1>nul|| set /a pagelineremain=0


  goto :eof
  
  
  
   :globalpageupdate
   rem if not defined linemain (set linemain=0)
   if not defined lastlinemain set lastlinemain=0
         
        rem linemain should be name 'pagelinemain' - no time for this 
        
           set /a linemain=pagelinespend / pagelinefull
         
           set /a lineres=pagelinespend %% pagelinefull
           
           
          
          
          rem echo;//  1>&2&          set globalpage 1>&2&           set linemain 1>&2&           set lastlinemain 1>&2
           
          
           
           
         set /a 3/(lastlinemain-linemain) 2>nul 1>nul &&( 
              if defined locpage    set /a locpage+=linemain-lastlinemain
       set /a globalpage+=linemain-lastlinemain
        set /a lastlinemain=linemain
      
           )
      
      
    goto :eof
    
    
    
  
  
 :globalpageupdate1
           set /a lineres=pagelinespend %% pagelinefull
           
           
        set /a dummy=5/lineres 2>nul 1>nul || (
              if defined locpage    set /a locpage+=1
       set /a globalpage+=1
      )
      
    goto :eof
    
    
    
    
    
  
 :singlefile
 set linemax=80
 set /a line1max=linemax+6
 @rem usage : call :singlefile fullpathfilename prefix
 set uwlinepostfix= 
 @rem if not defined uwline, calc total line and , set uwline=[a space. ]  set uwlinepostfix=%uwline% a like. 
rem  echo in :singlefile
 if  "%~1"=="" @echo 0% : 1st params should not be empty. bail out. 
set line=0
set lineres=0
set prefix=%2
set filetotalline=%3
if  defined filetotalline set filetotalline=%filetotalline: =%
if not defined filetotalline set filetotalline=0
@rem this %2 could be used as global file id number. 

set logic=0
set locpage=1
set /a gendguess=pageend+tloc
set /a gstartguess=pageend+1


 set /a pagestart=pageend+1 
        
         set logic=1
           call :pageinfo
           
             set /a globalpage+=1
                
@echo # /*--------------------------------------------------------------------------*/
@echo # /*BW: %uwline%/
                call set  ddtemp=page: %%globalpage%%/%%gstartguess%%:%%gendguess%%  ;  %%locpage%% / 1:%%tloc%%
              set ddtemp
set /a pagelinespend+=3

set zeroline=1








rem echo 'findstr /n .* "%~dpsnx1"'


REM insert sed  insert leading space here r, 
set flno=0
for /f " tokens=1 delims=" %%a in ('type %~sdpnx1^|lineno   ') do (
              
              set zeroline=0
              set /a flno+=1
              set "var=%%a"
               set /a line+=1

	call :globalpageupdate


rem this ' set /a pagelinespend+=1' is paired with the below  'call :singleline_m'  's     'if defined var' clause  
rem purpose of bring forward  ' set /a pagelinespend+=1'  is to display the page   globalpage  right in below 
      
       set /a pagelinespend+=1




        set /a dummy=5/lineres 2>nul 1>nul || (
        	
         @echo # /*------------------------------------------------------------------*/
                @call echo:fid,len :%uwline%,%uwlinepostfix%
                call set  ddtemp=page: %%globalpage%%/%%gstartguess%%:%%gendguess%%  ;  %%locpage%% / 1:%%tloc%%
              set ddtemp
        @echo # /*------------------------------------------------------------------*/
        set /a pagelinespend+=4

        )

        setlocal enabledelayedexpansion


set  vlv=!var:~%line1max%!
set  var=!var:~0,%line1max%!

REM assert var is defined , because we are using   'findstr /n'  or lineno.cmd here ,
rem  content of lineno.cmd  one-liner
rem @sed -e "s/^/:   /"  |sed -e "="  |sed -n -e "  ;N ;s/\n//  ;   ;p "|sed -e "s/^/       /"|sed -e "s/[^:]*\([^:]\{5\}:\)/\1/"

echo:!var!
if defined vlv call :varlenvar
rem call :singleline_m
rem call :singleline_m




set postsed=0






rem call :singleline&set postsed=1


        
        
        
        
        set endlocallogic=1
        for /f "tokens=1-6 delims= "   %%G in ("!pagelinespend! !globalpage!    !lastlinemain! !linemain! !lineres! !locpage!    ") do (
        endlocal
        rem set /a 3/endlocallogic 2>nul 1>nul &&(endlocal&set endlocallogic=0)
        set pagelinespend=%%G
        set globalpage=%%H
       
          set lastlinemain=%%I
          rem echo set lastlinemain=%%I 1>&2
        set linemain=%%J
         set lineres=%%K
          if defined locpage set locpage=%%L
        )
    
)
REM end main for each line !



if x%3 neq x set /a %3=filetotalline

@echo # /*--------------------------------------------------------------------*/
@echo # /*EW: %uwline%/
                call set  ddtemp=page: %%globalpage%%/%%gstartguess%%:%%gendguess%%  ;  %%locpage%% / 1:%%tloc%%
              set ddtemp
set /a pagelinespend+=3
set /a pages=(pagelinespend+pagelinefull-1)/pagelinefull
set /a pagelineremain=pagelinefull*pages-pagelinespend
echo call :blankpage %pagelineremain% 1>&2
call :pageinfo
if %pagelineremain% gtr 0 (
call :blankpage %pagelineremain%
set /a pagelinespend+=pagelineremain
)
set /a pageend=globalpage

set /a filetotalline=line
goto :eof







goto :eof



:varlenvar

 rem set pagelinespend=0
 

rem set flno=1

:varlenvar1
set var_test=!vlv!
if defined var_test (

      rem echo:!flno!:    !var_test:~0,80!
      echo:            !var_test:~0,%linemax%!
      set /a pagelinespend+=1
      
      
      
      set vlv=!var_test:~%linemax%!
      set /a flno+=1
      goto :varlenvar1
)
rem set  pagelinespend
rem endlocal&set /a pagelinespend=%pagelinespend%

goto :eof




:singleline

		     
				 rem sed -e "/^\/Mediabox/{s/595/980/;}"
		
		  rem set/p"=%~2:"<nul
		@echo:!flno!:    !var!
goto :eof
:singleline_m
           if defined var set var2=!var:~60,60!
            if defined var2 set /a pagelinespend+=1&call :globalpageupdate
		   if defined var set var3=!var:~120,60!
		     if defined var3 set /a pagelinespend+=1&call :globalpageupdate
		     
           if defined var  set vartest=!var:~220,1!
           if defined vartest set vartest=.+.+...TOWN_OMITTED
		     
		     
		     
		     
		     		   if defined var set var4=!var:~180,40!!vartest!
		     		   rem   '.+.+...TOWN_OMITTED'   is of len 19
		     		   
		     if defined var4 set /a pagelinespend+=1&call :globalpageupdate
		     
		     
		     if defined var set var=!var:~0,60!
				 
		  rem set/p"=%~2:"<nul
		@echo:!flno!:  !var!
		 if defined var2  @echo(      !var2!
		 if defined var3  @echo(      !var3!
		 if defined var4  @echo(      !var4!
		 
		 
		 
		 rem it is better not to use @echo; here 
		 rem echo;        /?fasfdasfas asdfasd - it will show echo 's help message. 
		 rem echo:         /? and echo (        /?   will disp "         /?"  literally .
		 
  goto :eof



@rem todo: add a each file total line, accum line, percent function , as pdf's tag. 
@rem add total line of the current file after USER WATERMARK. 
 this might be better :  e.g. number all the processed file into a log file: file_number : filename . 
 change echo:!line!:!content! , into, echo _ !file_number!  !line!:!content!

:blankpage
 set h=%~1
 if not defined h goto :eof
for /l %%a in (1 1 %h% ) do @echo _
goto :eof















:DO


if "x%~s1" equ "x" call :usage & goto :eof

del /q %~sdp0\dirlineouttemp.txt

if not "%~1"==""   (call dirline %1 %2 %3 %4 %5 %6 %7 %8  2>nul 1>%~sdp0\dirlineouttemp.txt
if exist %~sdp0\dirlineouttemp.txt (call :do1) else goto :eof


)   else if exist %~sdp0\townjob*.txt (
                    for %%x in (%~sdp0\townjob*.txt)  do echo %%x
                    @echo %~0 will print out  each of them , enter to proceed ,  close this window to exit.
                    time /t 30   
                    rem assume townjob*.txt has the same format  as dirline output  
                        for %%x in (%~sdp0\townjob*.txt)  do (copy /y "%%x" %~sdp0\dirlineouttemp.txt

                    call :do1 >%~sdp0\%%~nx.txt
                    )


) else call :usage & goto :eof

goto :eof




del /q %~sdp0\dirlineouttemp_done.txt
ren  %~sdp0\dirlineouttemp.txt dirlineouttemp_done.txt

:do1


:step1

            set lastlinemain=0

            set pagelinespend=0
            
            rem set /a pagelinefull=64
            
            set /a pageline=pagelinefull-4
            set gtot=0
            set uwline=uwater.

            @rem  force clear the temp var i want to use by now. 

            (set approxtownforout) 2>nul 1>nul  && call :setclear approxtownforout
            (set townforout) 2>nul 1>nul && call :setclear townforout

            set forcnt=1000
            
            @echo calculating total number of lines , please wait: 
            set /a pagelinespend+=1
            @echo dirline %1 %2 %3 %4 %5 %6 %7 %8
            set /a pagelinespend+=1

            for /f "tokens=1,2,* delims=;" %%a in (%~sdp0\dirlineouttemp.txt) do (
            set /a forcnt+=1
            @rem call :fix forcnt digit. 



            set /a gtot+=%%b
            rem echo token a is %%a
            rem echo token b is %%b
            rem echo token c is %%c
            rem echo token d is %%d
            rem call echo townforout%%forcnt%% will be set to %%a:%%b:%%c:%%d
            call set townforout_%%forcnt%%_=%%a;%%b;%%c
            rem call set townforout%%forcnt%%



            @rem stderr is just the filename. 
            )
            set gtot
            set /a pagelinespend+=1
            rem goto eof

            rem goto :text
            set singline=0
            set tline=0
            set pagestart=0
            set pageend=0
            set /a single_quo=0
            set /a single_residue=0








:step2
            @rem  2. PRINT OUT SUMMARY
            for /f "delims=;= tokens=1,2,3,4,5" %%a in ('set townforout 2^>nul') do (
            rem
            )

            set /a pages=(pagelinespend+pagelinefull-1)/pagelinefull
            set /a pagelineremain=pagelinefull*pages-pagelinespend
            set /a pageend=pages

            rem set page
            set /a pagestart_toc=pagestart
            set /a pageend_toc=pageend
            REM REM goto :eof

            @rem the format is townforoutXXX=2:70:c:\users0\uss\\filename.txt
            @rem delims is = and ;




            rem so %%a is townforoutXXX, 
            rem %%b is file's id, 
            rem %%c is line in file,
            rem  %%d is filename. 




             for /f "delims=;= tokens=1,2,3,4" %%a in ('set townforout') do   if exist "%%d"  (
             set "ndpd=%%~dpd"
             call set "ndpd=%%ndpd:~-45%%"
             set "nxd=%%~nxd"
             call set "nxd=%%nxd:~-45%%"
             
             
             
             
               @ echo %%b ;dp; "%%~dpd" 1>&2
                 @ echo %%b ;nx; "%%~nxd" 1>&2
               @call echo %%b ;dp; "%%ndpd%%"
               set /a pagelinespend+=1
                 @call echo %%b ;nx; "%%nxd%%"
                 set /a pagelinespend+=1

               rem call :singlecount "%%b"  singleline
               
               set /a singleline=%%c
               if not defined singleline set singleline=0
               (set singleline)   1>&2
               @rem soft hard bug ; in batch mode i got   a 'Environment variable singleline    not defined'Environment variable singleline    not defined
               set /a single_quo=singleline / %pageline%
               (set single_qu)   1>&2
               
               @rem first i got a  'missing operator' here ,and a residue larger than %pageline% 
               
               set /a single_residue=singleline %% pageline
               
               (set single_residue)   1>&2
               @rem important - soft bug : if you use any round parenthesis brace in arith set /a , it will first parse by this outer if-clause. 
               
               set /a residuelogic=0
               @rem deal with residue carry. 
               rem if %%singleline%% neq 0 if  %%single_residue%% neq 0 set residuelogic=1
               set /a dummydummy=0/single_residue 2>nul 1>nul && set /a residuelogic+=1
               set /a dummydummy=0/single_residue 2>nul 1>nul || set /a residuelogic-=1
               set /a dummydummy=0/singleline 2>nul 1>nul || set /a residuelogic=0
               (set residuelogic)   1>&2
               set /a singlepage=single_quo +  residuelogic
               (set singlepage)   1>&2
               
               
               
               set /a pagestart=1+pageend
               set /a pageend=singlepage+pagestart-1
               rem (set page)   1>&2
               

                set /a tline+=%%c
              @call set/p= OK. , line range : 1-%%singleline%% <nul  1>&2
              echo/   1>&2
              @call set/p= OK. , line range : 1-%%singleline%% <nul 
              echo/
            set /a pagelinespend+=1
                @call set/p= OK. , page range  %%pagestart%%-%%pageend%% <nul  1>&2
                  echo/   1>&2
              @call set/p= OK. , page range  %%pagestart%%-%%pageend%% <nul 
              echo/
              set /a pagelinespend+=1
              @call set approx%%a=%%b;%%c;%%dpage range %%pagestart%%-%%pageend%% 
              
              

              rem @call echo %%tline%%
              
              
              
              @ call pcbar %%tline%% %%gtot%%  1>&2
              @ call pcbar %%tline%% %%gtot%% 
              set /a pagelinespend+=2
              
             
             
              
             )


            @rem END PRINT OUT SUMMARY

            @echo _
            set /a pagelinespend+=1
            @echo _
            set /a pagelinespend+=1
            @echo _
            set /a pagelinespend+=1
            @Echo Summary is done, now proceed the text ?
            set /a pagelinespend+=1
            @echo close the window to exit. Enter 3 time to continue..
            set /a pagelinespend+=1

            call :pageinfo
            call :blankpage %pagelineremain%
             set /a pagelinespend+=pagelineremain








            @rem 3. step - -PROCESS THT TEXT
 :step3
            :text
            @rem the format output by dirline is townforoutXXX=2:70:c:\users0\uss\\filename.txt
            @rem delims is = and :
            @rem so %%a is townforoutXXX, %%b is file's id, %%c is line in file, %%d:%%e is filename. 

            set /a globalpage=pageend_toc
            set /a pagestart=pagestart_toc
            set /a pageend=pageend_toc
            set /a single_quo=0
            set /a single_residue=0
            set /a singleline=0
            set /a tline=0

             for /f "delims==; tokens=1-4" %%a in ('set townforout') do (
             set uwline_d=%%d
             call set "uwline_d=%%uwline_d:~-45%%"
             call set "uwline=%%b ; %%c ;%%uwline_d:~-45%%"
             
              if exist "%%d"  (
             @echo Processing file %%b: "%%d"   1>&2
             set /a singleline=%%c
                if not defined singleline set singleline=0
             set /a singleline+=6
             rem 6 for BOF 3 lines , and EOF 3 lines , 
             set /a tloc=singleline/pageline + 1
             rem below logic is not needed : 
                         rem set /a tlocres=singleline%pageline
                    rem set /a 3/tlocres 2>nul 1>nul&&set /a tloc+=1
             
             
             @rem tloc is  approximately . 
             

              call :globalpageupdate
               call :singlefile "%%d"  %%b tline
              
                 @rem output just like bible's text
              @rem since i want its output could be redir from stdout, the above line could not be postfix with 2>nul 1>nul
              @call set/p= OK. , line range : 1-%%c <nul 1>&2
              @echo/1>&2
              @call echo %%c 1>&2
              rem call :blankpage
              
              
             rem set page   1>&2
             
             @rem 可以在这里不用%%a, 用一个新的名字
             @rem not use townforout
             @call set %%a___=%%~nxd         ;   %%b  ;  %%c
             @call set %%a_dpnx=%%d
              @call set %%a_pr=  %%pagestart%%-%%pageend%% 
              
              
              
                REM call :blankpage
              @rem call :pcbar %%tline%% %%totalline%%
             ) else (@echo Not found file "%%b" 1>&2)
             )

             @echo there

            :firstset
              set townforout
             :2ndset
             set townforout   1>&2
             @rem soft hard soft display bug : if you do not use call here, it will eat :first set 's  output and eat :3rdafter set  's output, i do not know why. 
             :3rdafterset
            set/p=this is 3 part using set p <nul 1>&2
              @echo this is 3 part  1>&2
 title yt_finished
 goto :eof














:setclear
 for /f "delims== tokens=1*" %%a in ('set %1') do (
set %%a=

)

goto :eof