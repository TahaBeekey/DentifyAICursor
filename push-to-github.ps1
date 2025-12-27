# Script to push your project to GitHub
# Make sure Git is installed: https://git-scm.com/download/win

param(
    [string]$GitHubUsername = "",
    [string]$RepositoryName = ""
)

Write-Host "=== GitHub Export Script ===" -ForegroundColor Cyan
Write-Host ""

# Check if git is available
try {
    $gitVersion = git --version
    Write-Host "Git found: $gitVersion" -ForegroundColor Green
} catch {
    Write-Host "ERROR: Git is not installed or not in PATH!" -ForegroundColor Red
    Write-Host "Please install Git from: https://git-scm.com/download/win" -ForegroundColor Yellow
    exit 1
}

# Initialize git repository (if not already initialized)
if (-not (Test-Path .git)) {
    Write-Host "Initializing git repository..." -ForegroundColor Yellow
    git init
    Write-Host "Git repository initialized." -ForegroundColor Green
} else {
    Write-Host "Git repository already initialized." -ForegroundColor Green
}

# Add all files
Write-Host "Adding files to git..." -ForegroundColor Yellow
git add .

# Create initial commit (check if there are changes to commit)
$status = git status --porcelain
if ($status) {
    Write-Host "Creating initial commit..." -ForegroundColor Yellow
    git commit -m "Initial commit: DentifyAI automation pour dentistes"
    Write-Host "Commit created successfully." -ForegroundColor Green
} else {
    Write-Host "No changes to commit." -ForegroundColor Yellow
}

Write-Host ""
Write-Host "=== Repository Setup Complete ===" -ForegroundColor Green
Write-Host ""

# If GitHub username and repo name are provided, set up remote and push
if ($GitHubUsername -and $RepositoryName) {
    Write-Host "Setting up GitHub remote..." -ForegroundColor Yellow
    
    # Set branch to main
    git branch -M main
    
    # Check if remote already exists
    $remoteExists = git remote | Select-String -Pattern "origin"
    if ($remoteExists) {
        Write-Host "Remote 'origin' already exists. Updating..." -ForegroundColor Yellow
        git remote set-url origin "https://github.com/$GitHubUsername/$RepositoryName.git"
    } else {
        git remote add origin "https://github.com/$GitHubUsername/$RepositoryName.git"
    }
    
    Write-Host "Remote configured: https://github.com/$GitHubUsername/$RepositoryName.git" -ForegroundColor Green
    Write-Host ""
    Write-Host "Pushing to GitHub..." -ForegroundColor Yellow
    git push -u origin main
    
    Write-Host ""
    Write-Host "=== Success! Your code is now on GitHub ===" -ForegroundColor Green
    Write-Host "Repository URL: https://github.com/$GitHubUsername/$RepositoryName" -ForegroundColor Cyan
} else {
    Write-Host "=== Manual Setup Required ===" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "To complete the GitHub export:" -ForegroundColor White
    Write-Host "1. Create a new repository on GitHub: https://github.com/new" -ForegroundColor White
    Write-Host ""
    Write-Host "2. Run this script with parameters:" -ForegroundColor White
    Write-Host "   .\push-to-github.ps1 -GitHubUsername YOUR_USERNAME -RepositoryName YOUR_REPO_NAME" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "   OR manually run these commands:" -ForegroundColor White
    Write-Host "   git branch -M main" -ForegroundColor Yellow
    Write-Host "   git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO_NAME.git" -ForegroundColor Yellow
    Write-Host "   git push -u origin main" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "   (For SSH, use: git@github.com:YOUR_USERNAME/YOUR_REPO_NAME.git)" -ForegroundColor Gray
}

