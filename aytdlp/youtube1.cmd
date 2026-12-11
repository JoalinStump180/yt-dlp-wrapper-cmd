 @echo off
 echo in YOUTUBE1.cmd %*
rem akane^^^nagase
rem ^%^* can be both double quoted or not double quoted, 
set Harley-Raine= MARY HAS A LITTLE SHEEP  MARY HAS A LITTLE SHEEP  MARY HAS A LITTLE SHEEP 
rem drop the part after &
echo set youtube1_cmdline=%~1
set youtube1_cmdline=%~1
set youtube1_cmdline|findstr /l /c:"/?"&& (
set "youtube1_cmdline=%youtube1_cmdline:/?=//%"
set "youtube1_cmdline=%youtube1_cmdline:/?=//%"
set "youtube1_cmdline=%youtube1_cmdline:/?=//%"
rem echo please do not use "/?"|colorit &pause

)
rem set youtube1_cmdline=%   ~     1  - use this to get rid of the & and the part after &
 rem set youtube1_cmdline=%     * - use this to keep the & and the part after &
  set youtube1_cmdline
    title yt_downloading:youtube.cmd:%*
    if not defined  yt_download_dir set yt_download_dir=v:\udc64x
if not exist "%yt_download_dir%\youtubetemp" md "%yt_download_dir%\youtubetemp" 
if exist %yt_download_dir%\\yt_Test pause

set doreal=1

  if not exist %yt_download_dir%\\yt_Test call echo call youtube.cmd  %%youtube1_cmdline%%
  if not exist %yt_download_dir%\\yt_Test call youtube.cmd  %%youtube1_cmdline%%
goto :eof












:remark

use "^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^something"  (without quotes)  as input
then, yturl , as displayed  , is ^^something