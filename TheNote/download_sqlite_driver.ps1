# PowerShell script to download sqlite-jdbc jar into WEB-INF/lib
$uri = "https://repo1.maven.org/maven2/org/xerial/sqlite-jdbc/3.36.0.3/sqlite-jdbc-3.36.0.3.jar"
$out = Join-Path -Path (Split-Path -Parent $MyInvocation.MyCommand.Definition) -ChildPath "WEB-INF\lib\sqlite-jdbc-3.36.0.3.jar"
Write-Host "Downloading $uri to $out"
try {
    Invoke-WebRequest -Uri $uri -OutFile $out -UseBasicParsing -ErrorAction Stop
    Write-Host "Downloaded successfully."
} catch {
    Write-Error "Download failed: $_"
}
