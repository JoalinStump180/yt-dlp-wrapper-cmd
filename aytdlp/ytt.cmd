@echo off
  set yt_download_dir=v:\udc64x

set yt_from_resume=1
title yt_downloading:
goto :do


Purpose :

Usage/format :








goto :eof


:help

        help


goto :eof

if /i "%~1"=="call"  call :%2 %3 %4 %5 %6 %7 %8 %9&goto :eof
 
if /i "%~1"=="help"  ( call heredoc %~dpnx0&goto :eof)

:DO
 set yt=ytt
echo:%*|fi shorts /video    &&set yt_short=1
echo:%*|fi   @ playlist&&set yt_playlist=1
  set resolution=720

call cdtt %yt_download_dir%
 
if not defined yt_test start /min youtube %*
if not defined yt_test exit
 
goto :eof





goto :eof
goto :eof