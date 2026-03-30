@echo off
setlocal

:: ===== GIF LINKS =====
set "gif1=https://raw.githubusercontent.com/boxedbycheeseled-lab/gifs/main/BALLKNOWLEDGECROSS.gif"
set "gif2=https://raw.githubusercontent.com/boxedbycheeseled-lab/gifs/main/ballspongebob%20dancing.gif"
set "gif3=https://raw.githubusercontent.com/boxedbycheeseled-lab/gifs/main/peak.gif"

:: ===== SAVE FILES IN TEMP WITH ORIGINAL NAMES =====
set "gif1file=%TEMP%\BALLKNOWLEDGECROSS.gif"
set "gif2file=%TEMP%\ballspongebob dancing.gif"
set "gif3file=%TEMP%\peak.gif"

:: ===== DOWNLOAD GIFS =====
if not exist "%gif1file%" powershell -Command "Invoke-WebRequest '%gif1%' -OutFile '%gif1file%'"
if not exist "%gif2file%" powershell -Command "Invoke-WebRequest '%gif2%' -OutFile '%gif2file%'"
if not exist "%gif3file%" powershell -Command "Invoke-WebRequest '%gif3%' -OutFile '%gif3file%'"

:: ===== OPEN GIF 1 (Top-Left) =====
set "HTA1=%TEMP%\gif1.hta"
> "%HTA1%" echo ^<html^>^<head^>^<hta:application id="GIF1" border="none" scroll="no" showintaskbar="no" singleinstance="yes" caption="no"^>^</head^>^<body style="margin:0;overflow:hidden;"^>^<img src="%gif1file%" style="width:200px;height:200px;"^>^<script^>window.resizeTo(200,200);window.moveTo(50,50);^</script^>^</body^>^</html^>
start "" mshta.exe "%HTA1%"

:: ===== OPEN GIF 2 (Top-Right) =====
set "HTA2=%TEMP%\gif2.hta"
> "%HTA2%" echo ^<html^>^<head^>^<hta:application id="GIF2" border="none" scroll="no" showintaskbar="no" singleinstance="yes" caption="no"^>^</head^>^<body style="margin:0;overflow:hidden;"^>^<img src="%gif2file%" style="width:200px;height:200px;"^>^<script^>window.resizeTo(200,200);window.moveTo(800,50);^</script^>^</body^>^</html^>
start "" mshta.exe "%HTA2%"

:: ===== OPEN GIF 3 (Middle-Screen) =====
set "HTA3=%TEMP%\gif3.hta"
> "%HTA3%" echo ^<html^>^<head^>^<hta:application id="GIF3" border="none" scroll="no" showintaskbar="no" singleinstance="yes" caption="no"^>^</head^>^<body style="margin:0;overflow:hidden;"^>^<img src="%gif3file%" style="width:200px;height:200px;"^>^<script^>window.resizeTo(200,200);window.moveTo(400,300);^</script^>^</body^>^</html^>
start "" mshta.exe "%HTA3%"