@echo off
chcp 65001 > nul
set JAVA_HOME=E:\tools\jdk17
set KAFKA=E:\tools\kafka_2.12-3.7.2
set BOOT=localhost:9092,localhost:9093,localhost:9094
set KAFKA_HEAP_OPTS=-Xmx512m -Xms256m
cd /d "%~dp0"
rem Компиляция продюсера и потребителя (библиотеки kafka-clients берутся из установки Kafka)
if not exist classes mkdir classes
"%JAVA_HOME%\bin\javac.exe" -encoding UTF-8 -cp "%KAFKA%\libs\*" -d classes src\ChatProducer.java src\ChatConsumer.java
echo Готово: kafka\classes
