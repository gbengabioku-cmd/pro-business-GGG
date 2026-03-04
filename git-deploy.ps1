# Git Deployment Script for NovaTech Website
# Simple step-by-step guide to deploy your website using Git

Write-Host "🚀 Git Deployment for NovaTech Website" -ForegroundColor Green
Write-Host "=====================================" -ForegroundColor Green

Write-Host ""
Write-Host "📋 Prerequisites:" -ForegroundColor Yellow
Write-Host "- You have Git installed ✅" -ForegroundColor Green
Write-Host "- You are logged into GitHub ✅" -ForegroundColor Green
Write-Host "- You have created a GitHub repository named 'NovaTech'" -ForegroundColor White

Write-Host ""
Write-Host "❓ Have you created the GitHub repository?" -ForegroundColor Cyan
$repoCreated = Read-Host "Enter 'yes' or 'no'"

if ($repoCreated -ne 'yes') {
    Write-Host ""
    Write-Host "Please create the repository first:" -ForegroundColor Red
    Write-Host "1. Go to github.com" -ForegroundColor White
    Write-Host "2. Click '+' → 'New repository'" -ForegroundColor White
    Write-Host "3. Name: NovaTech" -ForegroundColor White
    Write-Host "4. Make it Public" -ForegroundColor White
    Write-Host "5. Add README file" -ForegroundColor White
    Write-Host "6. Click 'Create repository'" -ForegroundColor White
    Write-Host ""
    Write-Host "Then run this script again." -ForegroundColor Yellow
    exit
}

Write-Host ""
Write-Host "🔧 Setting up Git deployment..." -ForegroundColor Yellow

# Get GitHub username
Write-Host ""
$username = Read-Host "Enter your GitHub username"

if ([string]::IsNullOrWhiteSpace($username)) {
    Write-Host "❌ Username cannot be empty!" -ForegroundColor Red
    exit
}

$repoUrl = "https://github.com/$username/NovaTech.git"

Write-Host "Repository URL: $repoUrl" -ForegroundColor Cyan

# Add remote origin
Write-Host ""
Write-Host "📤 Adding remote origin..." -ForegroundColor Yellow
git remote add origin $repoUrl

# Check if remote was added successfully
$remoteCheck = git remote -v
if ($remoteCheck -match $username) {
    Write-Host "✅ Remote origin added successfully!" -ForegroundColor Green
} else {
    Write-Host "❌ Failed to add remote origin." -ForegroundColor Red
    Write-Host "Please check your username and try again." -ForegroundColor Yellow
    exit
}

# Push to GitHub
Write-Host ""
Write-Host "📤 Pushing to GitHub..." -ForegroundColor Yellow

# Set main branch and push
git branch -M main
git push -u origin main

Write-Host ""
Write-Host "✅ Successfully pushed to GitHub!" -ForegroundColor Green

# Instructions for GitHub Pages
Write-Host ""
Write-Host "📋 Next Steps for GitHub Pages:" -ForegroundColor Cyan
Write-Host "===============================" -ForegroundColor Cyan
Write-Host ""
Write-Host "1. Go to your repository: https://github.com/$username/NovaTech" -ForegroundColor White
Write-Host "2. Click 'Settings' tab" -ForegroundColor White
Write-Host "3. Scroll down to 'Pages' section" -ForegroundColor White
Write-Host "4. Under 'Source', select 'Deploy from a branch'" -ForegroundColor White
Write-Host "5. Choose 'main' branch and '/ (root)' folder" -ForegroundColor White
Write-Host "6. Click 'Save'" -ForegroundColor White
Write-Host ""
Write-Host "🌐 Your website will be live at:" -ForegroundColor Green
Write-Host "   https://$username.github.io/NovaTech" -ForegroundColor Cyan
Write-Host ""
Write-Host "📱 Share this URL with anyone to view your website on their phone!" -ForegroundColor Green
Write-Host ""
Write-Host "🎉 Deployment complete!" -ForegroundColor Green