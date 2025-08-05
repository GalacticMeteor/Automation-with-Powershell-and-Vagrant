# firewall_setup.ps1
# Configures Windows Firewall rules including SSH

# Set default firewall policies (Block inbound, Allow outbound)
Set-NetFirewallProfile -Profile Domain,Public,Private -DefaultInboundAction Block -DefaultOutboundAction Allow

# Allow inbound RDP (Remote Desktop)
New-NetFirewallRule -DisplayName "Allow RDP" -Direction Inbound -Protocol TCP -LocalPort 3389 -Action Allow

# Allow inbound HTTP (IIS default)
New-NetFirewallRule -DisplayName "Allow HTTP" -Direction Inbound -Protocol TCP -LocalPort 80 -Action Allow

# Allow inbound HTTPS (IIS SSL)
New-NetFirewallRule -DisplayName "Allow HTTPS" -Direction Inbound -Protocol TCP -LocalPort 443 -Action Allow

# Allow WinRM for remote PowerShell management
New-NetFirewallRule -DisplayName "Allow WinRM HTTP" -Direction Inbound -Protocol TCP -LocalPort 5985 -Action Allow

# Allow SSH (OpenSSH Server)
New-NetFirewallRule -DisplayName "Allow SSH" -Direction Inbound -Protocol TCP -LocalPort 22 -Action Allow

# Enable firewall profiles
Set-NetFirewallProfile -Profile Domain,Public,Private -Enabled True

Write-Host "Firewall configured successfully including SSH port 22."
