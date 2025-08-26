<# 
.SYNOPSIS
    Automated script to set up Active Directory Domain Services (AD DS) 
    with a new forest, OU, and user account.

.DESCRIPTION
    This script configures a static IP, installs AD DS, 
    promotes the server to a domain controller, 
    and creates a sample Organizational Unit (OU) and user.

.NOTES
    Author  : Esosa Okonedo
    Date    : 2025-08-26
    Version : 1.0
#>

# ================================
# Step 1: Set Static IP & DNS
# ================================
Write-Host "Configuring Static IP and DNS..." -ForegroundColor Cyan

New-NetIPAddress -InterfaceAlias "Ethernet" -IPAddress 192.168.50.99 -PrefixLength 24 -DefaultGateway 192.168.50.1
Set-DnsClientServerAddress -InterfaceAlias "Ethernet" -ServerAddresses 127.0.0.1


# Step 2: Install AD DS Role

Write-Host "Installing Active Directory Domain Services role..." -ForegroundColor Cyan

Install-WindowsFeature -Name AD-Domain-Services -IncludeManagementTools


# Step 3: Promote Server to Domain Controller

Write-Host "Promoting server to Domain Controller..." -ForegroundColor Cyan

Install-ADDSForest `
  -DomainName "homelab.local" `
  -DomainNetbiosName "HOMELAB" `
  -SafeModeAdministratorPassword (ConvertTo-SecureString "YourDSRMpassword123!" -AsPlainText -Force) `
  -InstallDns:$true `
  -Force:$true

# ⚠️ NOTE: The system will automatically reboot after promotion.


# Step 4: Post-Installation Commands
# (Run these AFTER reboot)

# Verify Domain Setup
  Get-ADDomain
  Get-ADForest
  Resolve-DnsName homelab.local


# Step 5: Create OU & User
Write-Host "Creating Organizational Unit and User..." -ForegroundColor Cyan

# Create OU
New-ADOrganizationalUnit -Name "IT" -Path "DC=homelab,DC=local"

# Create User
New-ADUser -Name "John Doe" -GivenName "John" -Surname "Doe" `
  -SamAccountName "jdoe" -UserPrincipalName "jdoe@homelab.local" `
  -Path "OU=IT,DC=homelab,DC=local" `
  -AccountPassword (ConvertTo-SecureString "UserPassword123!" -AsPlainText -Force) `
  -Enabled $true

Write-Host "AD DS setup completed successfully!" -ForegroundColor Green
