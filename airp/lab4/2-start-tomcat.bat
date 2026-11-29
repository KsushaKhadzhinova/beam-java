@echo off
chcp 65001 > nul
rem Запуск Tomcat на порту 8079 с web-сервисом и веб-сокетом. Сначала выполните 1-build.bat.
set JAVA_HOME=E:\tools\jdk17
set CATALINA_HOME=E:\tools\apache-tomcat-9.0.122
set CATALINA_BASE=%~dp0tomcat-base

if not exist "%~dp0TranslateService\target\TranslateService.war" (
  echo Нет war-файла. Сначала запустите 1-build.bat
  pause
  exit /b 1
)

rem Настройка порта 8079 (server.xml) в отдельной папке tomcat-base
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0setup-tomcat-base.ps1"

rem war кидаем в webapps
copy /y "%~dp0TranslateService\target\TranslateService.war" "%CATALINA_BASE%\webapps\TranslateService.war"
rem ChatAnnotation.class кидаем в examples\WEB-INF\classes\websocket\chat
copy /y "%~dp0websocket\dist\websocket\chat\ChatAnnotation.class" "%CATALINA_BASE%\webapps\examples\WEB-INF\classes\websocket\chat\ChatAnnotation.class"
rem клиентская часть чата
copy /y "%~dp0websocket\chat.xhtml" "%CATALINA_BASE%\webapps\examples\websocket\chat.xhtml"

start "Tomcat 8079" "%CATALINA_HOME%\bin\catalina.bat" run
echo Подождите 10 секунд и откройте:
echo   http://localhost:8079/TranslateService/api/translate?word=дом
echo   http://localhost:8079/examples/websocket/chat.xhtml
pause
