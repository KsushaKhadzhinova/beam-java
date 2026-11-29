@echo off
chcp 65001 > nul
set JAVA_HOME=E:\tools\jdk17
set KAFKA=E:\tools\kafka_2.12-3.7.2
set BOOT=localhost:9092,localhost:9093,localhost:9094
set KAFKA_HEAP_OPTS=-Xmx512m -Xms256m
cd /d "%~dp0"
rem Запуск трёх брокеров, каждый в своём окне (порты 9092, 9093, 9094)
start "broker-1" "%KAFKA%\bin\windows\kafka-server-start.bat" config\server-1.properties
start "broker-2" "%KAFKA%\bin\windows\kafka-server-start.bat" config\server-2.properties
start "broker-3" "%KAFKA%\bin\windows\kafka-server-start.bat" config\server-3.properties
echo Подождите 15 секунд, затем запустите 3-create-topic.bat
