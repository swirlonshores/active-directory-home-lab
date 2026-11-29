#Requires -Modules ActiveDirectory

Write-Output "=== Domain & OUs ==="
Get-ADDomain | Select-Object Name, DNSRoot, NetBIOSName
Get-ADOrganizationalUnit -Filter * | Select-Object Name, DistinguishedName

Write-Output "`n=== User Account Summary ==="
$AllUsers = Get-ADUser -Filter *
[PSCustomObject]@{
    TotalUsers    = $AllUsers.Count
    EnabledUsers  = ($AllUsers | Where-Object { $_.Enabled -eq $true }).Count
    DisabledUsers = ($AllUsers | Where-Object { $_.Enabled -eq $false }).Count
}

Write-Output "`n=== Network Interfaces ==="
Get-NetIPAddress -AddressFamily IPv4 |
    Where-Object { $_.InterfaceAlias -notlike "Loopback*" } |
    Select-Object InterfaceAlias, IPAddress, PrefixLength