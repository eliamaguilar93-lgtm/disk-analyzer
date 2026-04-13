@echo off
echo ============================================
echo    DISK SPACE ANALYZER - Drive C:
echo ============================================
echo.

REM Get total drive info
echo [DRIVE INFO]
powershell -command "Get-Volume C | Format-List DriveLetter,FileSystemLabel,Size,SizeRemaining"
echo.

echo [TOP FOLDER SIZES ON C:\]
echo Scanning... this may take a few minutes...
echo.

powershell -command ^
  "Get-ChildItem -Path 'C:\' -Directory -Force -ErrorAction SilentlyContinue | ForEach-Object { " ^
  "  $size = (Get-ChildItem -Path $_.FullName -Recurse -Force -ErrorAction SilentlyContinue | Measure-Object -Property Length -Sum).Sum; " ^
  "  [PSCustomObject]@{ 'Folder' = $_.Name; 'Size_GB' = [math]::Round($size/1GB, 2); 'Size_MB' = [math]::Round($size/1MB, 0) } " ^
  "} | Sort-Object Size_GB -Descending | Format-Table -AutoSize"

echo.
echo [LARGEST FOLDERS IN C:\Users\monos]
powershell -command ^
  "Get-ChildItem -Path 'C:\Users\monos' -Directory -Force -ErrorAction SilentlyContinue | ForEach-Object { " ^
  "  $size = (Get-ChildItem -Path $_.FullName -Recurse -Force -ErrorAction SilentlyContinue | Measure-Object -Property Length -Sum).Sum; " ^
  "  [PSCustomObject]@{ 'Folder' = $_.Name; 'Size_GB' = [math]::Round($size/1GB, 2); 'Size_MB' = [math]::Round($size/1MB, 0) } " ^
  "} | Sort-Object Size_GB -Descending | Format-Table -AutoSize"

echo.
echo [TOP 20 LARGEST FILES ON C:\]
powershell -command ^
  "Get-ChildItem -Path 'C:\' -Recurse -File -Force -ErrorAction SilentlyContinue | " ^
  "Sort-Object Length -Descending | Select-Object -First 20 | " ^
  "ForEach-Object { [PSCustomObject]@{ 'Size_MB' = [math]::Round($_.Length/1MB, 1); 'Path' = $_.FullName } } | " ^
  "Format-Table -AutoSize -Wrap"

echo.
echo ============================================
echo    SCAN COMPLETE
echo ============================================
pause
