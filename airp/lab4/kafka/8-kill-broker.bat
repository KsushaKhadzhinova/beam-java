@echo off
chcp 65001 > nul
set JAVA_HOME=E:\tools\jdk17
set KAFKA=E:\tools\kafka_2.12-3.7.2
set BOOT=localhost:9092,localhost:9093,localhost:9094
set KAFKA_HEAP_OPTS=-Xmx512m -Xms256m
cd /d "%~dp0"
rem Имитация падения брокера: 8-kill-broker.bat 2  (остановит брокер 2)
powershell -NoProfile -Command "Get-CimInstance Win32_Process -Filter \"Name='java.exe'\" | Where-Object { $_.CommandLine -like '*server-%1.properties*' } | ForEach-Object { Stop-Process -Id $_.ProcessId -Force; 'Брокер %1 остановлен' }"
pause
