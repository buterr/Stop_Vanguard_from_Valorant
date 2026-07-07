@echo off
setlocal EnableExtensions

REM ============================================================
REM  Desativar-Vanguard.bat
REM  Para (STOP) os servicos do Riot Vanguard usando SOMENTE
REM  comandos do proprio Windows.
REM
REM  O QUE ELE FAZ:
REM    - Para o servico vgc (Vanguard - modo usuario)
REM    - Para o servico vgk (Vanguard - driver de kernel)
REM
REM  O QUE ELE NAO FAZ (de proposito):
REM    - NAO desinstala nada
REM    - NAO deleta servicos
REM    - NAO altera a inicializacao automatica (start= continua igual)
REM    - NAO mexe, move ou abre nenhum arquivo da Riot/Vanguard
REM
REM  RESULTADO: ao REINICIAR o PC, o Vanguard volta ao normal
REM  sozinho, porque a inicializacao automatica foi mantida.
REM ============================================================

REM ---- Auto-elevacao: pede permissao de administrador ----
net session >nul 2>&1
if %errorlevel% NEQ 0 (
    echo Solicitando permissao de administrador...
    powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

echo ============================================================
echo   DESATIVANDO O RIOT VANGUARD (apenas parando os servicos)
echo ============================================================
echo.

REM ---- 1) Parar o vgc (precisa ser parado ANTES do vgk) ----
echo [1/2] Parando o servico vgc (Vanguard - modo usuario)...
net stop vgc
if %errorlevel%==0 (
    echo    OK: vgc parado.
) else (
    echo    Aviso: vgc ja estava parado ou nao pode ser parado agora.
)
echo.

REM ---- 2) Parar o vgk (driver de kernel) ----
echo [2/2] Parando o servico vgk (Vanguard - driver de kernel)...
net stop vgk
if %errorlevel%==0 (
    echo    OK: vgk parado.
) else (
    echo    Aviso: vgk pode estar em uso pelo sistema e so parar apos reiniciar.
)
echo.

REM  Observacao: NAO usamos taskkill em nenhum processo da Riot.
REM  Forcar o encerramento de um processo da Riot poderia PARECER
REM  adulteracao. Ao parar o servico vgc, a bandeja (vgtray) fica
REM  inofensiva por conta propria e some no proximo boot.

echo ============================================================
echo   STATUS ATUAL DOS SERVICOS:
echo ------------------------------------------------------------
sc query vgc | findstr /I "STATE"
sc query vgk | findstr /I "STATE"
echo ============================================================
echo.
echo Pronto. O Vanguard foi PARADO (nao desinstalado).
echo A inicializacao automatica foi MANTIDA: ao REINICIAR o PC,
echo o Vanguard volta ao normal sozinho.
echo.
echo Obs.: enquanto estiver parado, o Valorant NAO vai abrir.
echo       Para joga-lo agora, basta reiniciar o PC.
echo.
pause
endlocal
