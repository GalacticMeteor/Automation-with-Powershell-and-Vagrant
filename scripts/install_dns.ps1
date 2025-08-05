# dns_setup.ps1
# Full script to install DNS Server, create zones, and add records

# --- Configurable parameters ---
$domainName = "example.local"           # Your DNS domain
$forwardZoneFile = "$domainName.dns"    # Forward zone file name

$reverseNetworkId = "192.168.1"         # Reverse lookup network ID (for 192.168.1.0/24)
$reverseZoneFile = "$reverseNetworkId.in-addr.arpa.dns"  # Reverse zone file name

$hostName = "host1"                     # Hostname to add
$hostIP = "192.168.1.10"                # IPv4 address of the host
$ptrRecordName = "10"                   # Last octet of IP for PTR record

# --- Install DNS Server Role ---
Write-Host "Installing DNS Server role..."
Install-WindowsFeature -Name DNS -IncludeManagementTools -ErrorAction Stop

# --- Create Forward Lookup Zone ---
Write-Host "Creating forward lookup zone $domainName..."
if (-not (Get-DnsServerZone -Name $domainName -ErrorAction SilentlyContinue)) {
    Add-DnsServerPrimaryZone -Name $domainName -ZoneFile $forwardZoneFile -DynamicUpdate Secure -ErrorAction Stop
} else {
    Write-Host "Forward lookup zone $domainName already exists."
}

# --- Create Reverse Lookup Zone ---
Write-Host "Creating reverse lookup zone $reverseNetworkId.in-addr.arpa..."
if (-not (Get-DnsServerZone -Name "$reverseNetworkId.in-addr.arpa" -ErrorAction SilentlyContinue)) {
    Add-DnsServerPrimaryZone -NetworkId $reverseNetworkId -ZoneFile $reverseZoneFile -DynamicUpdate Secure -ErrorAction Stop
} else {
    Write-Host "Reverse lookup zone $reverseNetworkId.in-addr.arpa already exists."
}

# --- Add A Record ---
Write-Host "Adding A record: $hostName.$domainName -> $hostIP"
Add-DnsServerResourceRecordA -Name $hostName -ZoneName $domainName -IPv4Address $hostIP -CreatePtr:$false -ErrorAction Stop

# --- Add PTR Record ---
Write-Host "Adding PTR record: $hostIP -> $hostName.$domainName"
Add-DnsServerResourceRecordPtr -Name $ptrRecordName -ZoneName "$reverseNetworkId.in-addr.arpa" -PtrDomainName "$hostName.$domainName" -ErrorAction Stop

Write-Host "DNS Server setup and configuration complete."
