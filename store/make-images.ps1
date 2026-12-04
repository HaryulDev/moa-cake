# Google Play store images: 6 phone screenshots (1080x1620) + feature graphic (1024x500)
# Needs the local server running at http://localhost:8765 (see .claude/serve.js)
$out = Split-Path -Parent $MyInvocation.MyCommand.Path
$exe = "C:\Program Files\Google\Chrome\Application\chrome.exe"
$prof = Join-Path $env:TEMP "chromeshot"
function Shot([string]$exe, [string]$prof, [string]$out, $s, $file, $w, $h, $dsf){
  $a = @('--headless=new','--disable-gpu','--hide-scrollbars','--no-first-run',"--user-data-dir=$prof","--window-size=$w,$h","--force-device-scale-factor=$dsf",'--virtual-time-budget=8000',"--screenshot=$(Join-Path $out $file)","http://localhost:8765/store/shot.html?s=$s")
  Start-Process -FilePath $exe -ArgumentList $a -Wait -NoNewWindow -RedirectStandardError (Join-Path $env:TEMP "chromeshot.log")
}
1..6 | ForEach-Object { Shot $exe $prof $out $_ "screenshot-$_.png" 600 900 1.8 }
Shot $exe $prof $out 'feature' 'feature-graphic.png' 1024 500 1
Get-ChildItem $out -Filter *.png | Select-Object Name, Length
