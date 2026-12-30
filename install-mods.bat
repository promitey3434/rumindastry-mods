@echo off
chcp 65001>nul
title Mindustry mods - install
set "SRC=%~dp0mods"
set "DST=%APPDATA%\Mindustry\mods"
if not exist "%DST%" mkdir "%DST%"
echo Установка модов в: %DST%
copy /Y "%SRC%\*.zip" "%DST%\" >nul
copy /Y "%SRC%\*.jar" "%DST%\" >nul
echo.
echo Установлено файлов: 
dir /b "%SRC%" | find /c /v ""
echo.
echo Готово! Запустите Mindustry и проверьте список модов.
pause
