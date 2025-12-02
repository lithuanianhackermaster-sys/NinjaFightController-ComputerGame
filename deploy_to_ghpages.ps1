# Deploy Ubload_to_github folder to gh-pages branch
# USAGE: Open PowerShell in repo root and run this script.
# WARNING: This script will create/overwrite the gh-pages branch on the remote.

$branch = 'gh-pages'
$workTree = 'Ubload_to_github'

# Ensure git repo
if (-not (Test-Path -Path .git)) { Write-Error 'This script must be run from the repo root containing a .git directory.'; exit 1 }

# Save current branch
$current = git rev-parse --abbrev-ref HEAD
Write-Host "Current branch: $current"

Write-Host "Deploying $workTree to branch $branch..."

try {
    git checkout --orphan $branch 2>$null
    git --work-tree=$workTree add --all
    git --work-tree=$workTree commit -m "Deploy site from Ubload_to_github"
    git push origin $branch --force
    Write-Host "Deployed to origin/$branch"
} finally {
    git checkout -f $current 2>$null
}
