@echo off
setlocal enabledelayedexpansion

title Jogo da Velha

for /l %%i in (0,1,8) do (
    set "casa%%i= "
)

set /a linha=1
set /a coluna=1

:: teste
set "casa0=X"
set "casa4=O"

:: ===========================================
:: Iniciar o jogo
:InicioJogo
call :DesenharTabuleiro

echo   W A S D movem, Q sai

choice /c wasdq /n >nul
set /a tecla=%errorlevel%

if %tecla%==1 goto mover_cima
if %tecla%==2 goto mover_esquerda
if %tecla%==3 goto mover_baixo
if %tecla%==4 goto mover_direita
if %tecla%==5 exit /b

goto InicioJogo

:: ===========================================
:: Mover o cursor
:mover_cima
set /a linha-=1
if %linha% lss 0 set /a linha=2
goto InicioJogo

:mover_baixo
set /a linha+=1
if %linha% gtr 2 set /a linha=0
goto InicioJogo

:mover_esquerda
set /a coluna-=1
if %coluna% lss 0 set /a coluna=2
goto InicioJogo

:mover_direita
set /a coluna+=1
if %coluna% gtr 2 set /a coluna=0
goto InicioJogo

:: ===========================================
:: Desenho do tabuleiro
:DesenharTabuleiro

cls
set /a posicao=linha*3+coluna

for /l %%i in (0,1,8) do (
    if %%i==%posicao% (
        set "tela%%i=[!casa%%i!]"
    ) else (
        set "tela%%i= !casa%%i! "
    )
)

echo.
echo   JOGO DA VELHA
echo.

echo    %tela0% ^| %tela1% ^| %tela2%
echo   -----+-----+-----
echo    %tela3% ^| %tela4% ^| %tela5%
echo   -----+-----+-----
echo    %tela6% ^| %tela7% ^| %tela8%
echo.
exit /b
