#!/usr/bin/env powershell
# 🚀 Smart Dustbin - Automated GitHub Push Script
# This script automates pushing your project to GitHub
# Run this AFTER installing Git and creating your GitHub repository

# ============================================
# CONFIGURATION - CHANGE THESE VALUES!
# ============================================

$GITHUB_USERNAME = "YOUR_GITHUB_USERNAME"      # Change to your GitHub username
$GITHUB_EMAIL = "your@email.com"               # Change to your email
$REPO_NAME = "smart-dustbin"                   # Repository name
$PROJECT_PATH = "c:\Users\Devansh Joshi\Documents\PlatformIO\Projects\SmartDetectionDustbin"

# If using HTTPS with token (not SSH), enter your token here
# Go to https://github.com/settings/tokens to generate one
$GITHUB_TOKEN = ""                             # Optional: Personal Access Token

# ============================================
# SCRIPT START
# ============================================

Write-Host "🚀 Smart Dustbin - GitHub Push Script" -ForegroundColor Cyan
Write-Host "=====================================" -ForegroundColor Cyan
Write-Host ""

# Check if Git is installed
Write-Host "Checking Git installation..." -ForegroundColor Yellow
try {
    $git_version = git --version
    Write-Host "✅ Git found: $git_version" -ForegroundColor Green
} catch {
    Write-Host "❌ Git is not installed!" -ForegroundColor Red
    Write-Host "Download from: https://git-scm.com/download/win" -ForegroundColor Yellow
    exit 1
}

# Validate configuration
Write-Host ""
Write-Host "Validating configuration..." -ForegroundColor Yellow

if ($GITHUB_USERNAME -eq "YOUR_GITHUB_USERNAME") {
    Write-Host "❌ Please set your GitHub username in the script!" -ForegroundColor Red
    exit 1
}

if ($GITHUB_EMAIL -eq "your@email.com") {
    Write-Host "❌ Please set your email in the script!" -ForegroundColor Red
    exit 1
}

Write-Host "✅ Configuration validated" -ForegroundColor Green

# Configure Git
Write-Host ""
Write-Host "Configuring Git..." -ForegroundColor Yellow
git config --global user.name "$GITHUB_USERNAME"
git config --global user.email "$GITHUB_EMAIL"
Write-Host "✅ Git configured" -ForegroundColor Green

# Navigate to project
Write-Host ""
Write-Host "Navigating to project..." -ForegroundColor Yellow
if (-not (Test-Path $PROJECT_PATH)) {
    Write-Host "❌ Project path not found: $PROJECT_PATH" -ForegroundColor Red
    exit 1
}
cd $PROJECT_PATH
Write-Host "✅ In project directory: $(Get-Location)" -ForegroundColor Green

# Check if already a git repo
Write-Host ""
Write-Host "Checking for existing Git repository..." -ForegroundColor Yellow
if (Test-Path ".git") {
    Write-Host "✅ Git repository already initialized" -ForegroundColor Green
} else {
    Write-Host "Initializing new Git repository..." -ForegroundColor Yellow
    git init
    Write-Host "✅ Git repository initialized" -ForegroundColor Green
}

# Add all files
Write-Host ""
Write-Host "Staging all files..." -ForegroundColor Yellow
git add .
Write-Host "✅ Files staged" -ForegroundColor Green

# Show what will be committed
Write-Host ""
Write-Host "Files to be committed:" -ForegroundColor Yellow
git diff --cached --name-only

# Commit
Write-Host ""
Write-Host "Creating initial commit..." -ForegroundColor Yellow
$commit_msg = "Initial commit: Smart Dustbin v1.0.0 - Production Ready"
git commit -m $commit_msg
if ($LASTEXITCODE -eq 0) {
    Write-Host "✅ Commit created" -ForegroundColor Green
} else {
    Write-Host "⚠️  Commit message not created (might already be committed)" -ForegroundColor Yellow
}

# Add remote
Write-Host ""
Write-Host "Adding remote repository..." -ForegroundColor Yellow

if ($GITHUB_TOKEN) {
    $REMOTE_URL = "https://$GITHUB_USERNAME`:$GITHUB_TOKEN@github.com/$GITHUB_USERNAME/$REPO_NAME.git"
} else {
    $REMOTE_URL = "https://github.com/$GITHUB_USERNAME/$REPO_NAME.git"
}

# Check if remote already exists
$remote_exists = git remote | Select-String "origin"
if ($remote_exists) {
    Write-Host "Remote 'origin' already exists, removing..." -ForegroundColor Yellow
    git remote remove origin
}

git remote add origin $REMOTE_URL
Write-Host "✅ Remote added: https://github.com/$GITHUB_USERNAME/$REPO_NAME.git" -ForegroundColor Green

# Rename branch to main
Write-Host ""
Write-Host "Ensuring main branch..." -ForegroundColor Yellow
git branch -M main
Write-Host "✅ Branch is 'main'" -ForegroundColor Green

# Push to GitHub
Write-Host ""
Write-Host "Pushing to GitHub..." -ForegroundColor Cyan
Write-Host "This may take a moment..." -ForegroundColor Yellow
Write-Host ""

git push -u origin main

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "✅ SUCCESS! Project pushed to GitHub!" -ForegroundColor Green
    Write-Host ""
    Write-Host "📊 Repository Information:" -ForegroundColor Cyan
    Write-Host "   URL: https://github.com/$GITHUB_USERNAME/$REPO_NAME" -ForegroundColor White
    Write-Host "   Branch: main" -ForegroundColor White
    Write-Host ""
    Write-Host "🎯 Next Steps:" -ForegroundColor Cyan
    Write-Host "   1. Visit your repository on GitHub" -ForegroundColor White
    Write-Host "   2. Verify all files are there" -ForegroundColor White
    Write-Host "   3. Create a v1.0.0 release tag" -ForegroundColor White
    Write-Host "   4. Add topics (arduino, iot, smart-home, etc.)" -ForegroundColor White
    Write-Host ""
    Write-Host "📝 To create a release:" -ForegroundColor Cyan
    Write-Host "   git tag -a v1.0.0 -m 'Smart Dustbin v1.0.0 - Production Ready'" -ForegroundColor White
    Write-Host "   git push origin v1.0.0" -ForegroundColor White
    Write-Host ""
} else {
    Write-Host ""
    Write-Host "❌ Push failed! Check the error above." -ForegroundColor Red
    Write-Host ""
    Write-Host "🔧 Troubleshooting:" -ForegroundColor Yellow
    Write-Host "   - Ensure you created the repository on GitHub first" -ForegroundColor White
    Write-Host "   - Verify your GitHub username and token/SSH key" -ForegroundColor White
    Write-Host "   - Check internet connection" -ForegroundColor White
    Write-Host "   - Try using SSH key instead of HTTPS token" -ForegroundColor White
    exit 1
}
