

@echo off

      for /l %%a in (1 1 5) do (
             set zfor=%%a
           call    echo \033[91;40m[DOWNLOAD YTTPLAYLIST]\033[97;40m prefix \033[92;40m %%zfor%% \033[97;40m   of    \033[94;40mn\033[97;40m  tent  \033[97;40m  post|cmdcolor
              
       )