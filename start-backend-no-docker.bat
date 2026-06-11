@echo off
setlocal
cd /d "%~dp0"

if exist ".env" (
  for /f "usebackq tokens=1,* delims==" %%A in (".env") do (
    if not "%%A"=="" set "%%A=%%B"
  )
)

if "%DATABASE_URL%"=="" set "DATABASE_URL=sqlite:///./data/plants.db"

where py >nul 2>nul
if %errorlevel%==0 (
  set "PYTHON=py"
) else (
  where python >nul 2>nul
  if %errorlevel%==0 (
    set "PYTHON=python"
  ) else (
    echo Python was not found. Ask IT for Python, or run the backend on another machine.
    pause
    exit /b 1
  )
)

if not exist ".venv\Scripts\python.exe" (
  echo Creating local Python environment...
  %PYTHON% -m venv .venv
)

call ".venv\Scripts\activate.bat"
python -c "import fastapi, uvicorn, multipart, requests, pydantic" >nul 2>nul
if not %errorlevel%==0 (
  echo Installing backend Python packages...
  python -m pip install -r backend\requirements.txt
)
python -m uvicorn backend.main:app --host 0.0.0.0 --port 8000
