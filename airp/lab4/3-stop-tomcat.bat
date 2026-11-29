@echo off
chcp 65001 > nul
rem Остановка Tomcat лабы 4 (порт 8079). Tomcat лабы 3 (8080) не затрагивается.
set JAVA_HOME=E:\tools\jdk17
set CATALINA_HOME=E:\tools\apache-tomcat-9.0.122
set CATALINA_BASE=%~dp0tomcat-base
call "%CATALINA_HOME%\bin\shutdown.bat"
