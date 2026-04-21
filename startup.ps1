Write-Host "=== OpenSpec Startup ===" -ForegroundColor Cyan

# 1. Pull latest changes
$remoteUrl = git remote get-url origin
Write-Host "Pulling latest changes from: $remoteUrl" -ForegroundColor Yellow
git pull

# 2. Read handover document
if (Test-Path "HANDOVER.md") {
    Write-Host "`n--- Last Handover Notes ---" -ForegroundColor Green
    Get-Content "HANDOVER.md"
    Write-Host "---------------------------`n" -ForegroundColor Green
} else {
    Write-Host "No HANDOVER.md found." -ForegroundColor Gray
}

# 3. Prompt user
$choice = Read-Host "Ready to start work? (y/n)"
if ($choice -ne "y") {
    Write-Host "Exiting..."
    exit
}

Write-Host "Happy coding!" -ForegroundColor Magenta
