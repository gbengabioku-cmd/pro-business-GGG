# NovaTech Website Deployment Script
# PowerShell script to deploy your website to GitHub Pages

Write-Host "🚀 NovaTech Website Deployment Script" -ForegroundColor Green
Write-Host "=====================================" -ForegroundColor Green

# Check if git is installed
if (!(Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Host "❌ Git is not installed. Please install Git first." -ForegroundColor Red
    Write-Host "Download from: https://git-scm.com/downloads" -ForegroundColor Yellow
    exit
}

# Check if we're in a git repository
if (!(Test-Path ".git")) {
    Write-Host "❌ Not in a git repository. Initializing..." -ForegroundColor Yellow
    git init
    git add .
    git commit -m "Initial commit: NovaTech business website"
}

Write-Host "✅ Git repository is ready!" -ForegroundColor Green

# Instructions for GitHub setup
Write-Host ""
Write-Host "📋 DEPLOYMENT INSTRUCTIONS:" -ForegroundColor Cyan
Write-Host "============================" -ForegroundColor Cyan

Write-Host ""
Write-Host "1. Create GitHub Repository:" -ForegroundColor Yellow
Write-Host "   - Go to https://github.com" -ForegroundColor White
Write-Host "   - Sign in or create account" -ForegroundColor White
Write-Host "   - Click 'New repository'" -ForegroundColor White
Write-Host "   - Name it 'NovaTech' (or any name you prefer)" -ForegroundColor White
Write-Host "   - Click 'Create repository'" -ForegroundColor White

Write-Host ""
Write-Host "2. Add Remote Origin:" -ForegroundColor Yellow
Write-Host "   Run this command (replace YOUR_USERNAME with your GitHub username):" -ForegroundColor White
Write-Host "   git remote add origin https://github.com/YOUR_USERNAME/NovaTech.git" -ForegroundColor Magenta

Write-Host ""
Write-Host "3. Push to GitHub:" -ForegroundColor Yellow
Write-Host "   git branch -M main" -ForegroundColor White
Write-Host "   git push -u origin main" -ForegroundColor White

Write-Host ""
Write-Host "4. Enable GitHub Pages:" -ForegroundColor Yellow
Write-Host "   - Go to your repository on GitHub" -ForegroundColor White
Write-Host "   - Click 'Settings' tab" -ForegroundColor White
Write-Host "   - Scroll down to 'Pages' section" -ForegroundColor White
Write-Host "   - Under 'Source', select 'Deploy from a branch'" -ForegroundColor White
Write-Host "   - Choose 'main' branch and '/ (root)' folder" -ForegroundColor White
Write-Host "   - Click 'Save'" -ForegroundColor White

Write-Host ""
Write-Host "5. Your website will be live at:" -ForegroundColor Green
Write-Host "   https://YOUR_USERNAME.github.io/NovaTech" -ForegroundColor Cyan

Write-Host ""
Write-Host "📱 Your website will be accessible on any phone or device!" -ForegroundColor Green
Write-Host ""
Write-Host "Need help? Check the README.md file for detailed instructions." -ForegroundColor Yellow