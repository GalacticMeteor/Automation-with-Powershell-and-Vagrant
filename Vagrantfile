Vagrant.configure("2") do |config|
  config.vm.box = "mcree/win2019"

    # Fixed public IP - replace with a valid one from your network
  config.vm.network "public_network", ip: "192.168.1.109", bridge: "Intel(R) Wi-Fi 6 AX201"
  # Resize disk (requires vagrant-disksize plugin)
  config.disksize.size = '60GB'

  # Increase boot timeout (Windows takes a while on first boot)
  config.vm.boot_timeout = 3000
  
  # Forward RDP port to host
  config.vm.network "forwarded_port", guest: 80, host: 8080, auto_correct: true

  config.vm.provider "virtualbox" do |vm|
    vm.name = "vm-f1-powershell"
    vm.memory = 4096
    vm.cpus = 2
  end

  config.vm.communicator = "winrm"
  config.winrm.username = "vagrant"
  config.winrm.password = "vagrant"

  # Mount local folder so the script can be accessed inside the VM
  config.vm.synced_folder ".", "C:\\vagrant"

  # Initial provisioning (enable RDP, WinRM etc.)
  config.vm.provision "shell", inline: <<-SHELL
    $ErrorActionPreference = "Stop"
    Write-Host "Provisioning Windows Server 2019..."

    # Ensure necessary module is loaded
    Import-Module Microsoft.PowerShell.Security -ErrorAction Stop

    # Enable WinRM
    winrm quickconfig -quiet
    Set-Item -Path WSMan:\\localhost\\Service\\AllowUnencrypted -Value $true
    Set-Item -Path WSMan:\\localhost\\Service\\Auth\\Basic -Value $true
    Set-Item -Path WSMan:\\localhost\\Service\\Auth\\Negotiate -Value $true

    # Enable Remote Desktop
    Set-ItemProperty -Path 'HKLM:\\SYSTEM\\CurrentControlSet\\Control\\Terminal Server' -Name "fDenyTSConnections" -Value 0
    Enable-NetFirewallRule -DisplayGroup "Remote Desktop"
    Enable-NetFirewallRule -Name "WINRM-HTTP-In-TCP-PUBLIC"

    Write-Host "Base provisioning complete."
  SHELL

  # IIS provisioning using external PowerShell script
  config.vm.provision "shell", path: "scripts\\install_iis.ps1"
  config.vm.provision "shell", path: "scripts\\install_ssh.ps1"
  config.vm.provision "shell", path: "scripts\\install_firewall.ps1"
  config.vm.provision "shell", path: "scripts\\install_dns.ps1"
end