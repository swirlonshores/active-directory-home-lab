#Requires -Modules ActiveDirectory

<#
.SYNOPSIS
    Creates sample domain user accounts in a lab Organizational Unit.
.DESCRIPTION
    Sanitized lab script using placeholder names and a non-production password.
    Run on a Domain Controller or management host with RSAT ActiveDirectory installed.
#>

param(
    [string]$TargetOU = "OU=_USERS,DC=mydomain,DC=com",
    [string]$UpnDomain = "mydomain.com",
    [string]$PlainPassword = "ChangeMe!LabOnly123"
)

$SampleUsers = @(
    @{ GivenName = "Alex";   Surname = "Morgan"; SamAccountName = "amorgan"; Department = "IT Support" }
    @{ GivenName = "Jordan"; Surname = "Taylor"; SamAccountName = "jtaylor"; Department = "Operations" }
    @{ GivenName = "Casey";  Surname = "Brooks"; SamAccountName = "cbrooks"; Department = "Security" }
)

$SecurePassword = ConvertTo-SecureString -String $PlainPassword -AsPlainText -Force

foreach ($User in $SampleUsers) {
    $Upn = "$($User.SamAccountName)@$UpnDomain"

    if (-not (Get-ADUser -Filter "SamAccountName -eq '$($User.SamAccountName)'" -ErrorAction SilentlyContinue)) {
        New-ADUser `
            -Name "$($User.GivenName) $($User.Surname)" `
            -GivenName $User.GivenName `
            -Surname $User.Surname `
            -SamAccountName $User.SamAccountName `
            -UserPrincipalName $Upn `
            -Path $TargetOU `
            -Department $User.Department `
            -AccountPassword $SecurePassword `
            -Enabled $true `
            -ChangePasswordAtLogon $true

        Write-Output "Created user: $($User.SamAccountName) ($Upn)"
    }
    else {
        Write-Output "Skipped existing user: $($User.SamAccountName)"
    }
}