@echo off
title NeivaCore - Plataforma Inteligente Urbana
echo Iniciando NeivaCore en Modo Aplicacion de Escritorio...

:: Intenta abrir con Google Chrome en modo ventana de aplicacion (app mode)
start "" chrome.exe --app="http://localhost/neivacode/index.html" || start "" msedge.exe --app="http://localhost/neivacode/index.html" || start "" "C:\xampp\htdocs\neivacode\index.html"

exit
