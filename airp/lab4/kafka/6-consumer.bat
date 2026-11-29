@echo off
chcp 65001 > nul
set JAVA_HOME=E:\tools\jdk17
set KAFKA=E:\tools\kafka_2.12-3.7.2
set BOOT=localhost:9092,localhost:9093,localhost:9094
set KAFKA_HEAP_OPTS=-Xmx512m -Xms256m
cd /d "%~dp0"
rem Потребитель в группе chat-group. Запускать в нескольких окнах: 6-consumer.bat C1, C2, C3 ...
"%JAVA_HOME%\bin\java.exe" -Dfile.encoding=UTF-8 -cp "classes;%KAFKA%\libs\*" ChatConsumer %1
