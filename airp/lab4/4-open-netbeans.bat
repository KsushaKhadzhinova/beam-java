@echo off
chcp 65001 > nul
rem Открывает оба проекта лабы 4 в NetBeans (портативная копия на диске E), как в методичке.
rem В NetBeans: ПКМ на проекте - Clean and Build. Результат: TranslateService\target\TranslateService.war
rem и websocket\target\classes\websocket\chat\ChatAnnotation.class (то же, что war и .class из папки dist).
set JDK=E:\tools\jdk17
set NB=E:\beam-java\Apache NetBeans\bin\netbeans64.exe
start "" "%NB%" --jdkhome "%JDK%" --open "%~dp0TranslateService" --open "%~dp0websocket"
