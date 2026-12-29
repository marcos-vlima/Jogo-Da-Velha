@echo off
setlocal enabledelayedexpansion

title Jogo da Velha

for /l %%i in (0,1,8) do (
    set "casa%%i= "
)

set /a linha=1
set /a coluna=1

set "jogador=X"

:: ===========================================
:: Iniciar o jogo
:InicioJogo
call :DesenharTabuleiro

echo   Jogador atual: %jogador%
echo   W A S D movem, 1 marca, Q sai

choice /c wasd1q /n >nul
set /a tecla=%errorlevel%

if %tecla%==1 goto MoverCima
if %tecla%==2 goto MoverEsquerda
if %tecla%==3 goto MoverBaixo
if %tecla%==4 goto MoverDireita
if %tecla%==5 goto MarcarCasa
if %tecla%==6 exit /b

goto InicioJogo

:: ===========================================
:: Mover o cursor
:MoverCima
set /a linha-=1
if %linha% lss 0 set /a linha=2
goto InicioJogo

:MoverBaixo
set /a linha+=1
if %linha% gtr 2 set /a linha=0
goto InicioJogo

:MoverEsquerda
set /a coluna-=1
if %coluna% lss 0 set /a coluna=2
goto InicioJogo

:MoverDireita
set /a coluna+=1
if %coluna% gtr 2 set /a coluna=0
goto InicioJogo

:: ===========================================
:: Marcar a casa

:MarcarCasa

set /a posicao=linha*3+coluna

if not "!casa%posicao%!"==" " (
    echo   Casa ja marcada! Tente novamente.
    pause >nul
    goto InicioJogo
)

set "casa%posicao%=%jogador%"

if "%jogador%"=="X" (
    set "jogador=O"
) else (
    set "jogador=X"
)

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
