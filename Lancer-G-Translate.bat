@echo off
chcp 65001 >nul
title G-Translate - mode securise
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0serveur-g-translate.ps1"
pause
