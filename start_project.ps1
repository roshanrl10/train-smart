$root = "d:\Train-samrt mobile application"

Write-Host "Starting Train Smart Project..." -ForegroundColor Green

# 1. Start Backend
Write-Host "Launching Backend (Node.js)..." -ForegroundColor Cyan
Start-Process powershell -ArgumentList "-NoExit", "-Command", "& {cd '$root\backend'; Write-Host 'Starting Backend...'; npm start}"

# 2. Start AI Engine
Write-Host "Launching AI Engine (Python)..." -ForegroundColor Cyan
# Start with venv activation
Start-Process powershell -ArgumentList "-NoExit", "-Command", "& {cd '$root\ai_engine'; Write-Host 'Starting AI Engine...'; if (Test-Path 'venv') { .\venv\Scripts\activate } else { Write-Host 'Warning: venv not found!' -ForegroundColor Red }; python -m uvicorn app.main:app --host 0.0.0.0 --port 8000 --reload}"

# 3. Start Mobile App
Write-Host "Launching Mobile App (Flutter)..." -ForegroundColor Cyan
Start-Process powershell -ArgumentList "-NoExit", "-Command", "& {cd '$root\mobile'; Write-Host 'Starting Mobile App...'; flutter run}"

Write-Host "All services have been triggered to launch in separate windows." -ForegroundColor Green
Write-Host "Please check each window for errors." -ForegroundColor Yellow
