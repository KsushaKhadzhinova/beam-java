@echo off
chcp 65001 > nul
rem Сборка ЛР4: web-сервис (WAR) и класс ChatAnnotation.class. Пути как в методичке: JDK, Tomcat, Maven.
set JAVA_HOME=E:\tools\jdk17
set MVN=E:\tools\apache-maven-3.10.0\bin\mvn.cmd
set LIBS=%~dp0libs

echo [1/2] Web-сервис TranslateService (Clean and Build, получаем war)...
cd /d "%~dp0TranslateService"
call "%MVN%" -q clean package
if errorlevel 1 (
  echo Ошибка сборки сервиса
  pause
  exit /b 1
)

echo [2/2] Компиляция ChatAnnotation.java (только компиляция, без запуска)...
cd /d "%~dp0websocket"
if not exist dist\websocket\chat mkdir dist\websocket\chat
"%JAVA_HOME%\bin\javac.exe" -encoding UTF-8 -cp "%LIBS%\javax.servlet-api-3.1.0.jar;%LIBS%\javax.websocket-api-1.1.jar;%LIBS%\javax.websocket-client-api-1.1.jar" -d dist src\websocket\chat\ChatAnnotation.java
if errorlevel 1 (
  echo Ошибка компиляции ChatAnnotation
  pause
  exit /b 1
)
echo Готово: TranslateService\target\TranslateService.war и websocket\dist\websocket\chat\ChatAnnotation.class
