# Active Directory – Basics and Concepts

## Overview:

This directory contains hands-on Active Directory enumeration exercises focused on discovering hidden information in domain objects, user accounts, security groups, and the Windows Registry.

The exercises demonstrate how misconfigur♥ed attributes and overlooked system properties can expose sensitive information.

## Exercises

| # | Exercise                        | Objective                                                |
| - | ------------------------------- | -------------------------------------------------------- |
| 0 | Domain Reconnaissance           | Extract hidden data from domain attributes               |
| 1 | Service Account Enumeration     | Inspect extended service account attributes              |
| 2 | Group Metadata Inspection       | Discover hidden data in privileged group attributes      |
| 3 | Registry Investigation          | Identify custom Windows Registry keys and values         |
| 4 | Hidden User Attribute Discovery | Find sensitive information in overlooked user properties |

- Enumerate Active Directory domain information.
- Inspect standard and non-standard object attributes.
- Identify potentially exposed information in service accounts.
- Investigate security group metadata.
- Explore custom Windows Registry entries.
- Understand the importance of proper attribute management and security configuration.

## Lab Environment

- Windows Server (Active Directory Domain Services)
- Windows 11 Enterprise
- Kali Linux
- PowerShell / Active Directory module
- Remote administration using WinRM

## Results

Each exercise includes a corresponding flag file documenting the successful completion of the investigation.
