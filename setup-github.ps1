# GitHub Setup Script for NovaTech Website
# PowerShell script to authenticate with GitHub and create repository

Write-Host "🚀 GitHub Setup for NovaTech Website" -ForegroundColor Green
Write-Host "===================================" -ForegroundColor Green

# Check if GitHub CLI is available
if (!(Get-Command gh -ErrorAction SilentlyContinue)) {
    Write-Host "❌ GitHub CLI is not installed." -ForegroundColor Red
    Write-Host "Please install it from: https://cli.github.com/" -ForegroundColor Yellow
    Write-Host "Or use the manual method in README.md" -ForegroundColor Yellow
    exit
}

Write-Host "✅ GitHub CLI is available!" -ForegroundColor Green

# Authenticate with GitHub
Write-Host ""
Write-Host "🔑 Authenticating with GitHub..." -ForegroundColor Yellow
Write-Host "This will open your browser to log in to GitHub." -ForegroundColor White

try {
    gh auth login --web
    Write-Host "✅ Successfully authenticated with GitHub!" -ForegroundColor Green
} catch {
    Write-Host "❌ Authentication failed. Please try again." -ForegroundColor Red
    Write-Host "Or use the manual method in README.md" -ForegroundColor Yellow
    exit
}

# Get username
$username = (gh api user).login
Write-Host "Welcome, $username!" -ForegroundColor Green

# Create repository
Write-Host ""
Write-Host "🏗️ Creating GitHub repository..." -ForegroundColor Yellow

$repoName = "NovaTech"
$repoDescription = "NovaTech business website - Modern, responsive business site"

try {
    gh repo create $repoName --public --description $repoDescription --source=. --remote=origin
    Write-Host "✅ Repository '$repoName' created successfully!" -ForegroundColor Green
} catch {
    Write-Host "❌ Failed to create repository. It might already exist." -ForegroundColor Red
    Write-Host "Trying to add remote origin..." -ForegroundColor Yellow
    try {
        git remote add origin "https://github.com/$username/$repoName.git"
        Write-Host "✅ Remote origin added!" -ForegroundColor Green
    } catch {
        Write-Host "❌ Could not add remote origin." -ForegroundColor Red
        Write-Host "Please check your repository manually." -ForegroundColor Yellow
    }
}

# Push to GitHub
Write-Host ""
Write-Host "📤 Pushing to GitHub..." -ForegroundColor Yellow

try {
    git branch -M main
    git push -u origin main
    Write-Host "✅ Successfully pushed to GitHub!" -ForegroundColor Green
} catch {
    Write-Host "❌ Failed to push to GitHub." -ForegroundColor Red
    Write-Host "Error: $_" -ForegroundColor Red
}

# Instructions for GitHub Pages
Write-Host ""
Write-Host "📋 Next Steps:" -ForegroundColor Cyan
Write-Host "=============" -ForegroundColor Cyan
Write-Host ""
Write-Host "1. Go to your repository: https://github.com/$username/$repoName" -ForegroundColor White
Write-Host "2. Click 'Settings' tab" -ForegroundColor White
Write-Host "3. Scroll down to 'Pages' section" -ForegroundColor White
Write-Host "4. Under 'Source', select 'Deploy from a branch'" -ForegroundColor White
Write-Host "5. Choose 'main' branch and '/ (root)' folder" -ForegroundColor White
Write-Host "6. Click 'Save'" -ForegroundColor White
Write-Host ""
Write-Host "🌐 Your website will be live at:" -ForegroundColor Green
Write-Host "   https://$username.github.io/$repoName" -ForegroundColor Cyan
Write-Host ""
Write-Host "📱 Share this URL with anyone to view your website on their phone!" -ForegroundColor Green