@echo off
cd /d "%~dp0"
gcc -Wall -Wextra -pedantic -std=c99 -o P1.exe P1.c alimento.c || goto :fim
gcc -Wall -Wextra -pedantic -std=c99 -o P2.exe P2.c alimento.c estruturas.c interface.c || goto :fim
P1.exe
dir dados.bin
P2.exe
:fim
pause
