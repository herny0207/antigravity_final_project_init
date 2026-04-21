Write-Host "=== OpenSpec Ending ===" -ForegroundColor Cyan

# 1. Auto-detect active change
$changeName = "c01-state-machine-logic"
Write-Host "Verifying status for: $changeName" -ForegroundColor Yellow
openspec status --change $changeName

# 2. Handover writing
Write-Host "`n[Handover Notes] Enter your progress (Press Enter on an empty line to finish):" -ForegroundColor Green
$notes = ""

while ($true) {
    $line = Read-Host "> "
    if ([string]::IsNullOrWhiteSpace($line)) { break }
    $notes += $line + "`n"
}

if ($notes -ne "") {
    Write-Host "Saving handover notes to HANDOVER.md..." -ForegroundColor Yellow
    "## Handover - $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')" | Out-File -FilePath "HANDOVER.md" -Encoding utf8
    $notes | Out-File -FilePath "HANDOVER.md" -Append -Encoding utf8
} else {
    Write-Host "No notes entered. Skipping HANDOVER.md update." -ForegroundColor Gray
}

# 3. Git synchronization
Write-Host ""
$pushChoice = Read-Host "Push changes to GitHub? (y/n)"
if ($pushChoice -eq "y") {
    $commitMsg = Read-Host "Enter commit message (Leave blank for default)"
    if ([string]::IsNullOrWhiteSpace($commitMsg)) {
        $commitMsg = "Update - $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"
    }
    
    Write-Host "Staging changes..." -ForegroundColor Yellow
    git add .
    
    Write-Host "Committing..." -ForegroundColor Yellow
    git commit -m $commitMsg
    
    Write-Host "Pushing to: $(git remote get-url origin)" -ForegroundColor Yellow
    git push
    
    Write-Host "Done!" -ForegroundColor Cyan
} else {
    Write-Host "Push skipped. Remember to push your changes later." -ForegroundColor Gray
}
