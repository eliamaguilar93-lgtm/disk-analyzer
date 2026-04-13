@echo off
echo ============================================
echo    DISK SPACE ANALYZER - Drive C:
echo ============================================
echo.

echo [DRIVE INFO]
powershell -command "Get-Volume C | Format-List DriveLetter,FileSystemLabel,Size,SizeRemaining"
echo.

echo [TOP FOLDER SIZES ON C:\]
echo Scanning... this may take a few minutes...
echo.

powershell -command "$folders = Get-ChildItem 'C:\' -Directory -Force -ErrorAction SilentlyContinue; foreach($f in $folders){ $files = Get-ChildItem $f.FullName -Recurse -Force -File -ErrorAction SilentlyContinue; if($files){ $s = ($files | Measure-Object Length -Sum).Sum } else { $s = 0 }; $gb = [math]::Round($s/1GB,2); $mb = [math]::Round($s/1MB,0); Write-Host ('{0,10} MB  ({1,6} GB)  {2}' -f $mb,$gb,$f.Name) }; Write-Host ''"

echo.
echo [LARGEST FOLDERS IN C:\Users\monos]
powershell -command "$folders = Get-ChildItem 'C:\Users\monos' -Directory -Force -ErrorAction SilentlyContinue; foreach($f in $folders){ $files = Get-ChildItem $f.FullName -Recurse -Force -File -ErrorAction SilentlyContinue; if($files){ $s = ($files | Measure-Object Length -Sum).Sum } else { $s = 0 }; $gb = [math]::Round($s/1GB,2); $mb = [math]::Round($s/1MB,0); Write-Host ('{0,10} MB  ({1,6} GB)  {2}' -f $mb,$gb,$f.Name) }; Write-Host ''"

echo.
echo [TOP 20 LARGEST FILES ON C:\]
powershell -command "Get-ChildItem 'C:\' -Recurse -File -Force -ErrorAction SilentlyContinue | Sort-Object Length -Descending | Select-Object -First 20 | ForEach-Object { Write-Host ('{0,10} MB  {1}' -f [math]::Round($_.Length/1MB,1),$_.FullName) }"

echo.
echo ============================================
echo    SCAN COMPLETE
echo ============================================
pause
