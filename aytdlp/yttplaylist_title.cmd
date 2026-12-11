
 @echo off
 call mycon309
set fn=
set yt_titlelength=82s
echo yt-dlp --skip-download -I 1:1  --print "%%(playlist_count)s  %%(playlist_uploader).16s %%(playlist_uploader_id)s %%(playlist_title).66s youtubeplaylist[%%(playlist_id)s]" %*
echo yt-dlp --skip-download -I 1:1  --print "%%(uploader).13s%%(uploader_id)s ---[%%(id)s]--- %%(title).%yt_titlelength% [%%(upload_date)s][%resolution%]%postfix_ad%%yt_zz_suffix%%srt%%yttspostfix%[m1].mp4" %*
set yt_playlist=
echo %*|findstr /i /l /c:list&&set yt_playlist=1

if defined yt_playlist for /f "delims=" %%a in   ('yt-dlp --skip-download -I 1:1  --print "%%(playlist_count)s  %%(playlist_uploader).16s %%(playlist_uploader_id)s %%(playlist_title).66s youtubeplaylist[%%(playlist_id)s]" %*') do set "fn=%%~a"


if not defined yt_playlist for /f "delims=" %%a in ('yt-dlp --skip-download -I 1:1  --print "%%(uploader).13s%%(uploader_id)s ---[%%(id)s]--- %%(title).%yt_titlelength% [%%(upload_date)s][%resolution%]%postfix_ad%%yt_zz_suffix%%srt%%yttspostfix%[m1].mp4" %*')  do set "fn=%%~a"

set fn|colorit green
title yt_downloading:"%fn:~0,150%"