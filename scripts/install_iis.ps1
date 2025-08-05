# install_iis.ps1

Write-Host "Starting IIS installation..."

# Install IIS and core features
Install-WindowsFeature -Name Web-Server, Web-WebServer, Web-Common-Http, Web-Default-Doc, Web-Static-Content, Web-Dir-Browsing, Web-Http-Errors -IncludeManagementTools

# Verify installation
if (Get-WindowsFeature -Name Web-Server | Where-Object {$_.InstallState -eq "Installed"}) {
    Write-Host "IIS installed successfully."
} else {
    Write-Error "IIS installation failed."
    exit 1
}

# Create basic index.html
$sitePath = "C:\inetpub\wwwroot"
$indexFile = Join-Path $sitePath "index.html"

@"
<!DOCTYPE html>
<html>
<head>
    <title>IIS on Vagrant</title>
</head>
<body>
    <h1>Welcome to IIS running on Windows Server via Vagrant!</h1>
</body>
</html>
"@ | Set-Content -Path $indexFile -Encoding UTF8

Restart-Service -Name W3SVC

Write-Host "IIS setup complete. Website available at http://localhost:8080 (if port forwarding is set)."
