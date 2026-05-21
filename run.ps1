# Simple setup + run script (PowerShell)
$ErrorActionPreference = "Stop"

if (-Not (Test-Path .venv)) {
    python -m venv .venv
}

Write-Host "Activating venv..."
. .\.venv\Scripts\Activate.ps1

Write-Host "Installing requirements..."
pip install -r requirements.txt

Write-Host "Running Robot test..."
robot tests\search.robot
