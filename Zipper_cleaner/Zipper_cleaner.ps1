# Determines the folder where this script is located
$scriptPath = Split-Path -Parent $MyInvocation.MyCommand.Definition
Set-Location $scriptPath

Write-Host "==================================================" -ForegroundColor Blue
Write-Host " Starting Zipper_cleaner in: $scriptPath" -ForegroundColor White
Write-Host "==================================================" -ForegroundColor Green
Write-Host ""

# Gets all ZIP files and sorts them (oldest first)
$files = Get-ChildItem -Filter "*.zip" -File | Sort-Object LastWriteTime

if ($files.Count -gt 5) {
    $filesToDeleteCount = $files.Count - 5
    Write-Host "Total ZIP files found: $($files.Count)" -ForegroundColor Yellow
    Write-Host "Deleting the $filesToDeleteCount oldest file(s) to keep exactly 5." -ForegroundColor Yellow
    Write-Host "--------------------------------------------------" -ForegroundColor Gray
    
    # Selects only the files that need to be deleted
    $filesToDelete = $files | Select-Object -First $filesToDeleteCount
    
    foreach ($file in $filesToDelete) {
        # Display which file is being deleted
        Write-Host "Deleting: $($file.Name) (Date: $($file.LastWriteTime))" -ForegroundColor Red
        
        # Delete the file
        Remove-Item -Path $file.FullName -Force
        
        # 0.5 seconds pause to reduce system and network load
        Start-Sleep -Milliseconds 500
    }
    
    Write-Host "--------------------------------------------------" -ForegroundColor Gray
    Write-Host "Cleanup completed successfully!" -ForegroundColor Green
} else {
    Write-Host "Only $($files.Count) ZIP file(s) present. No cleanup required." -ForegroundColor Green
}

Write-Host "==================================================" -ForegroundColor Blue
Write-Host " Thank you for using Zipper_cleaner" -ForegroundColor White
Write-Host "==================================================" -ForegroundColor Green
Write-Host ""

# Prevents the window from closing immediately
Write-Host ""
Read-Host "Press ENTER to close this window..."