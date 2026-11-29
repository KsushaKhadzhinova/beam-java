@echo off
chcp 65001 > nul
set JAVA_HOME=E:\tools\jdk17
set KAFKA=E:\tools\kafka_2.12-3.7.2
set BOOT=localhost:9092,localhost:9093,localhost:9094
set KAFKA_HEAP_OPTS=-Xmx512m -Xms256m
cd /d "%~dp0"
rem Топик chat: 6 партиций, каждая в 3 копиях (по одной на брокер)
call "%KAFKA%\bin\windows\kafka-topics.bat" --bootstrap-server %BOOT% --create --topic chat --partitions 6 --replication-factor 3
call "%KAFKA%\bin\windows\kafka-topics.bat" --bootstrap-server %BOOT% --describe --topic chat
pause
