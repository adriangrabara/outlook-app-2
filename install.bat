@echo off
setlocal enabledelayedexpansion

:: Email Composer AI - Windows Installation Script

echo ================================================
echo   Email Composer AI - Installation Script
echo ================================================
echo.

:: Check if Node.js is installed
echo Checking prerequisites...
where node >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Node.js is not installed
    echo Please install Node.js from https://nodejs.org/
    echo Then run this script again.
    pause
    exit /b 1
) else (
    echo [OK] Node.js is installed
    node --version
)

echo.
echo Installing dependencies...
call npm install

if %ERRORLEVEL% EQU 0 (
    echo [OK] Dependencies installed successfully
) else (
    echo [ERROR] Failed to install dependencies
    pause
    exit /b 1
)

echo.
echo ================================================
echo   IMPORTANT: Configuration Required
echo ================================================
echo.
echo Before you can use the add-in, you need to:
echo.
echo 1. Get your Anthropic API key from:
echo    https://console.anthropic.com/
echo.
echo 2. Choose your deployment method:
echo.
echo    Option A: Testing Locally
echo    -------------------------
echo    - Edit 'index.html'
echo    - Add your API key to the fetch headers
echo    - Update 'manifest.xml' URLs to http://localhost:3000
echo    - Run: npm start
echo.
echo    Option B: Production Deployment
echo    --------------------------------
echo    - Set up backend proxy (see DEPLOYMENT.md)
echo    - Deploy frontend to Netlify/Vercel
echo    - Update 'manifest.xml' with your URLs
echo    - Never expose API key in frontend!
echo.
echo 3. Generate a unique GUID for your add-in:
echo    https://www.guidgenerator.com/
echo    Update the ^<Id^> in manifest.xml
echo.
echo 4. Load the add-in in Outlook:
echo    - File -^> Get Add-ins -^> My add-ins -^> Add from File
echo    - Select your manifest.xml file
echo.
echo ================================================
echo.

set /p configured="Have you configured your API key? (y/n): "

if /i "!configured!"=="y" (
    echo.
    echo [OK] Great! You can now start the development server:
    echo.
    echo   npm start
    echo.
    echo The server will run on http://localhost:3000
    echo.
    echo For detailed instructions, see:
    echo   - QUICKSTART.md (quick setup^)
    echo   - README.md (full documentation^)
    echo   - DEPLOYMENT.md (production deployment^)
    echo   - TROUBLESHOOTING.md (common issues^)
    echo.
) else (
    echo.
    echo [WARNING] Please configure your API key first.
    echo See QUICKSTART.md for detailed instructions.
    echo.
)

echo ================================================
echo   Installation script completed!
echo ================================================
echo.
pause
