# Active Directory Home Lab — Troubleshooting & Verification Notes

## 1. DHCP Lease & DNS Resolution Verification
* **Observation:** Verified `CLIENT1` received IPv4 address `172.16.0.100/24` from DHCP server `172.16.0.1`, with `172.16.0.1` configured as both Default Gateway and DNS Server and `mydomain.com` assigned as the DNS suffix.
* **Resolution:** Confirmed `DC` has IP Routing enabled across `_INTERNET_` (`10.0.2.15/24`) and `X_Internal_X` (`172.16.0.1/24`), allowing isolated internal clients to resolve domain records and reach external networks via NAT.

## 2. Domain Join Credential & Password Reset Check
* **Observation:** Initial domain join attempt from `CLIENT1` failed with an authentication error (`The user name or password is incorrect`).
* **Resolution:** Reset the target account password in Active Directory Users and Computers (ADUC) under `OU=_USERS,DC=mydomain,DC=com` and retried the domain join, receiving confirmation (`Welcome to the MYDOMAIN.COM domain`).

![Domain Join Credential Error](./domain-join-auth-error.png)

## 3. Disabled Account Logon Behavior
* **Observation:** Tested domain logon behavior for disabled accounts in `OU=_USERS,DC=mydomain,DC=com`.
* **Resolution:** Confirmed Windows blocks interactive sign-in on `CLIENT1` with `"Your account has been disabled. Please see your system administrator."`

![Disabled Account Logon Screen](./disabled-account-logon.png)

## 4. PowerShell Role Management & Elevation Checks
* **Observation:** Running `Get-DhcpServerv4Scope` and `Get-DnsServerForwarder` from a non-elevated session returned `WIN32 5 (PermissionDenied)`, and running in an elevated session returned `CommandNotFoundException` because the `DhcpServer` and `DnsServer` RSAT PowerShell modules were not installed on `DC`.
* **Resolution:** Verified installed modules via `Get-Module -ListAvailable -Name DhcpServer, DnsServer` and documented network/DHCP parameters using `ipconfig /all` and `Get-NetIPAddress`.
