# install_ssh.ps1
# Installs and configures OpenSSH Server on Windows

Write-Host "Installing OpenSSH Server..."

# Install OpenSSH Server
Add-WindowsCapability -Online -Name OpenSSH.Server~~~~0.0.1.0

# Confirm installation
$sshInstalled = Get-WindowsCapability -Online | Where-Object Name -like 'OpenSSH.Server*' | Where-Object State -eq 'Installed'
if ($sshInstalled) {
    Write-Host "OpenSSH Server installed successfully."
} else {
    Write-Error "Failed to install OpenSSH Server."
    exit 1
}

# Start the sshd service
Write-Host "Starting sshd service..."
Start-Service sshd

# Set service to start automatically
Set-Service -Name sshd -StartupType Automatic

# Configure firewall to allow SSH
Write-Host "Configuring firewall to allow SSH on port 22..."
New-NetFirewallRule -Name "OpenSSH-Server-In-TCP" `
    -DisplayName "OpenSSH Server (TCP-In)" `
    -Enabled True -Direction Inbound -Protocol TCP -Action Allow -LocalPort 22

Write-Host "`nOpenSSH Server is installed and running on port 22."
Write-Host "You can now connect via SSH using: ssh username@<windows-server-ip>`n"
