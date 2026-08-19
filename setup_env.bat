@echo off
echo =============================================
echo   Environment Setup (Windows)
echo =============================================

REM Create fresh venv
if exist nibm_env rmdir /s /q nibm_env
python -m venv nibm_env
call nibm_env\Scripts\activate.bat

REM Upgrade pip
python -m pip install --upgrade pip

REM Install in EXACT order to avoid conflicts
pip install -r requirements.txt

pip install ipykernel

REM Register kernel
python -m ipykernel install --user --name=nibm_env --display-name="NIBM Bot"

echo.
echo =============================================
echo   Setup Complete!
pause