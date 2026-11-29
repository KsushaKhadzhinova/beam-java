@echo off
chcp 65001 > nul
set JAVA_HOME=E:\tools\jdk17
set KAFKA=E:\tools\kafka_2.12-3.7.2
set BOOT=localhost:9092,localhost:9093,localhost:9094
set KAFKA_HEAP_OPTS=-Xmx512m -Xms256m
cd /d "%~dp0"
rem Один раз: форматирование хранилища трёх брокеров общим идентификатором кластера
for /f %%i in ('"%KAFKA%\bin\windows\kafka-storage.bat" random-uuid') do set CID=%%i
echo Кластер: %CID%
for %%n in (1 2 3) do call "%KAFKA%\bin\windows\kafka-storage.bat" format -t %CID% -c config\server-%%n.properties
pause
