@echo off
chcp 65001 > nul
set JAVA_HOME=E:\tools\jdk17
set KAFKA=E:\tools\kafka_2.12-3.7.2
set BOOT=localhost:9092,localhost:9093,localhost:9094
set KAFKA_HEAP_OPTS=-Xmx512m -Xms256m
cd /d "%~dp0"
rem Продюсер (жертва-отправитель). Имя можно передать параметром: 5-producer.bat Anna
"%JAVA_HOME%\bin\java.exe" -Dfile.encoding=UTF-8 -cp "classes;%KAFKA%\libs\*" ChatProducer %1
