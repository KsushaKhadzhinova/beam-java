@echo off
chcp 65001 > nul
set JAVA_HOME=E:\tools\jdk17
set KAFKA=E:\tools\kafka_2.12-3.7.2
set BOOT=localhost:9092,localhost:9093,localhost:9094
set KAFKA_HEAP_OPTS=-Xmx512m -Xms256m
cd /d "%~dp0"
rem Показать лидеров партиций и кто из потребителей какие партиции читает
call "%KAFKA%\bin\windows\kafka-topics.bat" --bootstrap-server %BOOT% --describe --topic chat
call "%KAFKA%\bin\windows\kafka-consumer-groups.bat" --bootstrap-server %BOOT% --describe --group chat-group
pause
