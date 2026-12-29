@echo off
setlocal

title Jogo da Velha

for /l %%i in (0,1,8) do (
    set "casa%%i= "
)

:: teste
set "casa0=X"
set "casa4=O"

call :DesenharTabuleiro
pause
exit /b

:: ===========================================
:: Desenho do tabuleiro
:DesenharTabuleiro

cls
echo.
echo   JOGO DA VELHA
echo.

echo    %casa0% ^| %casa1% ^| %casa2%
echo   ---+---+---
echo    %casa3% ^| %casa4% ^| %casa5%
echo   ---+---+---
echo    %casa6% ^| %casa7% ^| %casa8%
echo.
exit /b
