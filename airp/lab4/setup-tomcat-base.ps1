# Отдельная копия настроек Tomcat для лабы 4 (CATALINA_BASE), чтобы не трогать Tomcat лабы 3 (порт 8080).
# Делает то, что в методичке: в server.xml порт 8080 меняется на 8079. Порт остановки меняем на 8006,
# чтобы не конфликтовать с другим запущенным Tomcat.
param([string]$Home_ = "E:\tools\apache-tomcat-9.0.122", [string]$Base = "$PSScriptRoot\tomcat-base")

if (-not (Test-Path "$Base\conf\server.xml")) {
    New-Item -ItemType Directory -Force "$Base\logs", "$Base\temp", "$Base\work", "$Base\webapps" | Out-Null
    Copy-Item "$Home_\conf" "$Base\conf" -Recurse -Force
    # приложение examples с готовым веб-сокет-чатом берём из Tomcat (как в методичке)
    Copy-Item "$Home_\webapps\examples" "$Base\webapps\examples" -Recurse -Force
    $x = Get-Content "$Base\conf\server.xml" -Raw
    $x = $x -replace 'port="8080"', 'port="8079"' -replace 'port="8005"', 'port="8006"'
    [IO.File]::WriteAllText("$Base\conf\server.xml", $x, (New-Object Text.UTF8Encoding($false)))
    Write-Host "Создан tomcat-base, порт 8079"
}
