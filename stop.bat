@echo off
setlocal
cd /d "%~dp0" || exit /b 1
set "GAME_PROJECT_DIR=%CD%"
powershell.exe -NoProfile -Command "$ErrorActionPreference = 'Stop'; try { $marker = '-D2dJavaGame.project=' + $env:GAME_PROJECT_DIR; $quoted = [char]34 + $marker + [char]34; $processes = @(Get-CimInstance Win32_Process | Where-Object { $_.Name -eq 'java.exe' -and $_.CommandLine -and ($_.CommandLine.Contains($quoted) -or $_.CommandLine.Contains($marker + ' ')) -and $_.CommandLine -match '\sMain\s*$' }); foreach ($process in $processes) { Stop-Process -Id $process.ProcessId -ErrorAction Stop; Write-Host ('Jocul a fost oprit (PID ' + $process.ProcessId + ').') }; if ($processes.Count -eq 0) { Write-Host 'Nu exista niciun joc pornit cu start.bat din acest proiect.' } } catch { Write-Error $_; exit 1 }"
exit /b %errorlevel%
