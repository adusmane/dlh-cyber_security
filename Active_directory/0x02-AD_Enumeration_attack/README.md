# Active Directory – Enumeration & Credential Abuse

## Overview

This module focuses on Active Directory enumeration, Kerberos attack techniques, LDAP information disclosure, and credential abuse.

## Exercises

| # | Exercise | Objective |
|---|---|---|
| 0 | AS-REP Roasting | Identify accounts without Kerberos pre-authentication and recover credentials |
| 1 | Kerberoasting | Extract and crack Kerberos service tickets to obtain service account credentials |
| 2 | LDAP Enumeration & BloodHound | Discover exposed credentials in user descriptions and access restricted SMB shares |
| 3 | LDAP / adminDescription | Retrieve hidden information from non-standard domain attributes |
| 4 | DCSync Attack | Abuse domain replication privileges to extract password hashes and perform Pass-the-Hash authentication |

## Tools & Technologies

- **Impacket:** GetNPUsers, GetUserSPNs, secretsdump
- **Hashcat:** Offline password hash cracking
- **CrackMapExec:** SMB and LDAP enumeration
- **LDAP:** ldapsearch
- **BloodHound:** Active Directory relationship mapping
- **SMB:** smbclient

## Objetives

- Understand Kerberos authentication and common attack vectors.
- Identify accounts vulnerable to AS-REP Roasting.
- Enumerate SPNs and perform Kerberoasting.
- Discover exposed credentials through LDAP enumeration.
- Inspect non-standard Active Directory attributes.
- Understand domain replication permissions and DCSync.
- Perform Pass-the-Hash authentication using NTLM hashes.
- Recognize security misconfigurations that can lead to domain compromise.

## Lab Environment

- Windows Server – Active Directory Domain Services
- Windows 11 Enterprise
- Kali Linux
- Impacket
- CrackMapExec
- Hashcat
- BloodHound

## Results

Each exercise involves practical enumeration and exploitation tasks, with successful findings documented in the corresponding flag files.

