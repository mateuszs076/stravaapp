@echo off
echo.
echo  ============================================
echo   Strava Dashboard - lokalny serwer
echo  ============================================
echo.

:: Sprawdz czy Python jest zainstalowany
python --version >nul 2>&1
if errorlevel 1 (
    echo  [BLAD] Python nie jest zainstalowany!
    echo.
    echo  Pobierz Python ze strony: https://www.python.org/downloads/
    echo  Przy instalacji zaznacz "Add Python to PATH"
    echo.
    pause
    exit /b
)

echo  [OK] Python znaleziony
echo  [..] Uruchamiam serwer na http://localhost:8080
echo.
echo  Nacisnij Ctrl+C zeby zatrzymac serwer
echo.

:: Otworz przegladarka po 2 sekundach
start "" timeout /t 2 >nul & start "" "http://localhost:8080/strava-dashboard.html"

:: Uruchom serwer
python -m http.server 8080
