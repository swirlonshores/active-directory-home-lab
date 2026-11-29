# Active Directory Home Lab (`mydomain.com`)

## Overview
This project documents a virtualized Windows Active Directory lab built in Oracle VirtualBox to practice domain administration, segmented networking, DHCP/DNS verification, Group Policy management, and infrastructure troubleshooting.

## Lab Environment & Specifications

| Component | Configuration | Notes |
| :--- | :--- | :--- |
| **Hypervisor** | Oracle VirtualBox | Dual-homed DC (`DC`) + isolated client LAN (`CLIENT1`) |
| **Domain Controller** | `DC` (Windows Server) | AD DS, DNS, DHCP, IP routing/NAT enabled |
| **Client Workstation** | `CLIENT1` (Windows `10.0.26300.9974`) | Domain-joined to `mydomain.com`, DHCP client |
| **Domain / NetBIOS** | `mydomain.com` / `MYDOMAIN` | Primary DNS suffix & search list: `mydomain.com` |
| **WAN Interface (`_INTERNET_`)** | `10.0.2.15/24` (DHCP) | VirtualBox NAT (Gateway: `10.0.2.2`) |
| **LAN Interface (`X_Internal_X`)** | `172.16.0.1/24` (Static) | Isolated VirtualBox Internal Network |
| **Client Lease (`CLIENT1`)** | `172.16.0.100/24` (DHCP) | Default Gateway: `172.16.0.1`, DNS Server: `172.16.0.1` |

## Network Topology

![Active Directory Network Topology](./Network-Diagram/ad-network-topology.png)

```mermaid
graph TD
    Internet((Internet)) -->|VirtualBox NAT| NAT[Gateway: 10.0.2.2]
    NAT -->|NIC: _INTERNET_<br/>10.0.2.15/24| DC[Host: DC<br/>AD DS / DNS / DHCP / Routing]
    DC -->|NIC: X_Internal_X<br/>172.16.0.1/24| Switch[(VirtualBox Internal Switch)]
    Switch -->|DHCP: 172.16.0.100<br/>GW & DNS: 172.16.0.1| Client1[Host: CLIENT1<br/>Domain-Joined: mydomain.com]
```

## VirtualBox Network & DHCP/DNS Verification
* **Domain Controller (`DC`):** Uses `_INTERNET_` (`10.0.2.15/24` via NAT) for outbound connectivity and `X_Internal_X` (`172.16.0.1/24`) on the internal network with IP routing enabled.
* **Client Workstation (`CLIENT1`):** Attached to the internal network, receiving `172.16.0.100/24` via DHCP with `172.16.0.1` assigned as Default Gateway and DNS Server, and `mydomain.com` applied as the DNS suffix.

## Active Directory Structure

```text
mydomain.com
├── Domain Controllers
│   └── DC
├── _ADMINS
│   └── Dedicated administrative accounts
└── _USERS
    └── ~400+ bulk-provisioned standard user accounts
```

* **OU Segmentation:** Separates privileged accounts (`_ADMINS`) and domain controllers (`Domain Controllers`) from standard users (`_USERS`).
* **Bulk User Provisioning:** Populated ~400+ user accounts using a `first-initial + lastname` username pattern to simulate an enterprise directory for policy and authentication testing.

## Verification Screenshots

### Domain Controller Network Configuration (`DC`)
![Domain Controller IP Configuration](./Screenshots/dc-ipconfig.png)

### Client Network Configuration (`CLIENT1`)
![Client IP Configuration](./Screenshots/client1-ipconfig.png)

### Domain Join Confirmation
![Domain Join Confirmation](./Screenshots/domain-join-success.png)

### Domain User Authentication (`whoami`)
![Domain User Login Verification](./Screenshots/domain-user-login.png)

## Repository Structure
* `README.md` — Lab architecture, configuration, and verification summary
* `Network-Diagram/` — Network topology diagram
* `Screenshots/` — Sanitized `ipconfig /all`, domain join, and login verification captures
* `PowerShell-Scripts/` — Sanitized scripts for AD auditing and sample bulk user provisioning
* `Troubleshooting/` — Notes and screenshots covering domain join, account lockout/disable, and PowerShell administration checks

## Disclaimer
Built in an isolated home lab environment for educational and skill-building purposes. Do not deploy default lab settings or unhardened configurations in production.
