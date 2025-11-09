@echo off
echo 🔍 Verifying project before GitHub deployment...
echo.

echo ✅ Checking project structure...
if exist "industry_ready_api.py" (
    echo   ✅ Backend API found
) else (
    echo   ❌ Backend API missing
    goto :error
)

if exist "frontend\package.json" (
    echo   ✅ Frontend found
) else (
    echo   ❌ Frontend missing
    goto :error
)

if exist "browser-extension\manifest.json" (
    echo   ✅ Browser extension found
) else (
    echo   ❌ Browser extension missing
    goto :error
)

if exist "README.md" (
    echo   ✅ README found
) else (
    echo   ❌ README missing
    goto :error
)

if exist "requirements_simple.txt" (
    echo   ✅ Requirements file found
) else (
    echo   ❌ Requirements file missing
    goto :error
)

echo.
echo ✅ Testing backend import...
..\.venv\Scripts\python -c "import industry_ready_api; print('✅ Backend imports successfully')" 2>nul
if errorlevel 1 (
    echo   ❌ Backend has import errors
    echo   💡 Make sure virtual environment is set up and dependencies installed
    goto :error
)

echo.
echo ✅ Checking frontend dependencies...
cd frontend
if exist "node_modules" (
    echo   ✅ Node modules installed
) else (
    echo   ⚠️  Node modules not found - run 'npm install' in frontend directory
)
cd ..

echo.
echo ✅ Checking Git status...
git --version >nul 2>&1
if errorlevel 1 (
    echo   ❌ Git not installed
    echo   💡 Install Git from: https://git-scm.com/
    goto :error
) else (
    echo   ✅ Git is available
)

echo.
echo 🎉 Project verification complete!
echo.
echo 📊 Project Summary:
echo   • Backend: FastAPI with ML models
echo   • Frontend: React with dark mode
echo   • Extension: Universal browser extension
echo   • Documentation: Complete setup guides
echo   • Size: ~50MB (optimized)
echo.
echo 🚀 Ready to deploy to: https://github.com/Sathvik-Nagesh/Hate-Message-Analyzer
echo.
echo 💡 Next step: Run deploy_to_github.bat
echo.
goto :end

:error
echo.
echo ❌ Verification failed! Please fix the issues above before deploying.
echo.
pause
exit /b 1

:end
pause
