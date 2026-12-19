@echo off
setlocal enabledelayedexpansion

echo ================================================================
echo   Installazione Pacchetto Edo: ArtCraft + Premiere + Apple Kit
echo ================================================================
echo.

set "BASE_DIR=%~dp0"
set "SRC_SKILLS=%BASE_DIR%.claude\skills"
set "DEST_SKILLS=%USERPROFILE%\.claude\skills"
set "MCP_DIR=%BASE_DIR%premiere-pro-mcp"

if not exist "%DEST_SKILLS%" mkdir "%DEST_SKILLS%"

set /a count=0
for /D %%D in ("%SRC_SKILLS%\*") do (
    set "NAME=%%~nxD"
    if exist "%DEST_SKILLS%\!NAME!" rmdir /S /Q "%DEST_SKILLS%\!NAME!"
    xcopy /E /I /Q /Y "%%D" "%DEST_SKILLS%\!NAME!" >nul
    echo   [OK] skill: !NAME!
    set /a count+=1
)

echo.
echo Installate !count! skill in: %DEST_SKILLS%
echo.

where node >nul 2>&1
if not %errorlevel%==0 (
    echo   [!] Node.js NON trovato. Scaricalo da https://nodejs.org e rilancia questo script.
    pause
    exit /b 1
)
for /f "delims=" %%v in ('node -v') do echo   [OK] Node.js trovato: %%v

echo.
echo --- Configurazione Premiere Pro MCP ---
pushd "%MCP_DIR%"
call npm run setup:win
if not %errorlevel%==0 (
    echo   [!] setup:win ha dato un avviso, eseguo build manuale...
    call npm install
    call npm run build
)
popd

where claude >nul 2>&1
if %errorlevel%==0 (
    echo.
    echo --- Registrazione MCP in Claude Code ---
    call claude mcp remove premiere_pro >nul 2>&1
    call claude mcp add premiere_pro -e "PREMIERE_TEMP_DIR=%TEMP%\premiere-mcp-bridge" -- node "%MCP_DIR%\dist\index.js"
    echo   [OK] MCP 'premiere_pro' registrato in Claude Code!

    set /a ac_found=0
    for %%A in (effectcraft filmcraft anicraft vectorcraft photocraft) do (
        where %%A-cli >nul 2>&1
        if !errorlevel!==0 (
            call claude mcp remove %%A >nul 2>&1
            call claude mcp add %%A -- %%A-cli mcp
            echo   [OK] MCP ArtCraft '%%A' registrato in Claude Code!
            set /a ac_found+=1
        )
    )
    if !ac_found!==0 (
        echo   [i] CLI di ArtCraft non ancora trovate. Scarica ArtCraft + CLI da https://getartcraft.com
    )
) else (
    echo.
    echo   [!] Claude Code NON trovato. Installalo con:
    echo       npm install -g @anthropic-ai/claude-code
)

echo.
echo ================================================================
echo   FATTO! Tutte le !count! skill sono installate.
echo   - ArtCraft (EffectCraft / FilmCraft / AniCraft): https://getartcraft.com
echo   - Premiere Pro: Finestra ^> Estensioni ^> MCP Bridge (CEP)
echo ================================================================
echo Leggi LEGGIMI-EDO.md per tutti i prompt pronti!
echo.
pause
