# Publish to GitHub
# 1. Create repo at https://github.com/new (name: selenium-websocket-bidi)
# 2. Run: .\publish.ps1 -Username "your-github-username"
param([string]$Username = "")

if ([string]::IsNullOrWhiteSpace($Username)) {
    $Username = Read-Host "Enter your GitHub username"
}

Write-Host "`nStep 1: Create the repo on GitHub (if not done)" -ForegroundColor Yellow
Write-Host "  Go to: https://github.com/new?name=selenium-websocket-bidi" -ForegroundColor Cyan
Write-Host "  Click Create repository (do NOT add README)" -ForegroundColor Cyan
Start-Process "https://github.com/new?name=selenium-websocket-bidi&description=Selenium+fork+with+WebSocket+BiDi+enabled+by+default"
Read-Host "`nPress Enter after creating the repo to push..."

$repoUrl = "https://github.com/$Username/selenium-websocket-bidi.git"
Write-Host "`nStep 2: Pushing to $repoUrl" -ForegroundColor Cyan

git remote remove origin 2>$null
git remote add origin $repoUrl
git push -u origin main

if ($LASTEXITCODE -eq 0) {
    Write-Host "`nSuccess! Your repo: https://github.com/$Username/selenium-websocket-bidi" -ForegroundColor Green
} else {
    Write-Host "`nPush failed. Make sure:" -ForegroundColor Red
    Write-Host "  1. Repo exists at github.com/$Username/selenium-websocket-bidi"
    Write-Host "  2. You're logged in (use Personal Access Token if prompted)"
}
