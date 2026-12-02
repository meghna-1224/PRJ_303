
$ErrorActionPreference = "Stop"

# Move to the NLP service directory
Set-Location $PSScriptRoot

# Use the working global scientific Python packages
$env:PYTHONPATH = "C:\Users\meghna\AppData\Local\Programs\Python\Python313\Lib\site-packages"

Write-Host "Checking NLP dependencies..." -ForegroundColor Cyan

# Verify all required packages before starting
& ".\.venv\Scripts\python.exe" -c "import numpy.random, scipy, sklearn, fastapi, uvicorn, onnxruntime; print('All imports work!')"

if ($LASTEXITCODE -ne 0) {
    Write-Host "Dependency check failed. NLP service not started." -ForegroundColor Red
    exit 1
}

Write-Host "Starting PRJ_303 NLP Service..." -ForegroundColor Green

# Start FastAPI
& ".\.venv\Scripts\python.exe" -m uvicorn app:app --host 0.0.0.0 --port 8000
