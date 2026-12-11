call mycon309>nul
set ps=%*
set forcedownload=
if not defined ps goto :eof


  set targetwrite=
for %%a in ("%ps: =" "%") do if /i "%%~xa"==".txt"    set targetwrite="%%~a"
if not defined targetwrite set targetwrite="%~dpn0_log.txt"
set targetwrite|colorit green
if not  "%ps%"=="%ps:force =%" set forcedownload=1&set "ps=%ps:force =%"
if not defined ps goto :eof
set ps|colorit
set forcedownload|colorit

if not defined forcedownload find  "%*"  "%~dpn0_log.txt"&&goto :eof

yt-dlp --skip-download --print "%%(original_url)s;; %%(playlist_uploader)s %%(playlist_uploader_id)s %%(playlist_title)s %%(uploader).13s %%(uploader_id)s  ---- [%%(id)s][%%(upload_date)s] %%(title)s ; Markdatetime:%date%  %time% "  --flat-playlist   %ps% |tee -a %targetwrite%

goto :eof