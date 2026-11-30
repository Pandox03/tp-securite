Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot

git checkout -b main
git add README.md .gitignore
git commit -m "Initialisation du depot LogiAI"

git checkout -b tp6
git add .
git status --short
git commit -m "Atelier 6 : package logiai, commande et image Docker"

Write-Host "---- log ----"
git log -2 --format="%h %s"
Write-Host "---- show trailer check ----"
git log -2 --format="%B"
git status
