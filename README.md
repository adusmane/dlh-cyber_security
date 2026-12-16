# Cybersecurity Academy Luxembourg – Projects & Portfolio

Welcome to my cybersecurity learning repository. This repository contains projects, practical exercises, scripts, research, and technical assignments completed as part of my learning journey at **Cybersecurity Academy Luxembourg**.

The purpose of this repository is to document my progress, strengthen my technical skills, and build practical experience across different areas of cybersecurity, information security, and IT infrastructure.

## Author

**Ciprian Alexandru**

- LinkedIn: [Ciprian Alexandru](https://www.linkedin.com/in/ciprian-alexandru-dusmanescu-51495730/)
- Program: Cybersecurity Academy Luxembourg
- Repository: `dlh-cyber_security`

## About This Repository

This repository serves as the central workspace for my Cybersecurity Academy projects. It brings together hands-on assignments and practical implementations covering multiple cybersecurity domains.

The projects focus on understanding security concepts, developing technical problem-solving skills, exploring security tools, and applying theoretical knowledge to practical scenarios.

## Areas of Study

The repository includes projects and exercises related to the following areas:

- **Cybersecurity Basics** – Introductory Bash tasks, shell and process/signal management, hashing and password-cracking fundamentals, and forensic methodology.
- **Linux Security** – Auditing and hardening (`lynis`, `iptables`, `ufw`, SSH), SUID/SGID permissions, SELinux/AppArmor, and process-memory manipulation.
- **Network Security** – Passive and active reconnaissance, Nmap host discovery and advanced enumeration, and traffic analysis.
- **Web Application Security** – Host header injection, OWASP Top 10, Burp Suite, SQL/NoSQL injection, content discovery, file upload, IDOR, file inclusion, SSRF, command injection and XSS.
- **Vulnerability Research & Exploitation** – Nessus and Nmap assessment of a Windows 7 target (MS17-010), Metasploit usage, and custom Metasploit modules written in Ruby.
- **Programming & Scripting** – Ruby and Python scripts for DNS, HTTP, crawling, port scanning and password cracking, plus Bash automation.
- **Governance, Risk & Compliance** – Security policies, threat modeling (STRIDE, DREAD), quantitative risk assessment (CVSS, FAIR) and penetration-testing contracts.

## Repository Structure

Each topic has its own directory; modules inside follow the platform's numbering (`0x00_...`).
Most modules have a README describing the scripts and answers they contain.

```text
dlh-cyber_security/
├── cybersecurity_basics/                  # intro, shell basics, forensics, crypto, processes & signals
├── linux_security/                        # security basics, permissions, MAC, network protocols, buffer overflow
├── network_security/                      # passive/active recon, Nmap, traffic analysis, CTF
├── web_application_security/              # web fundamentals through XSS (0x00 - 0x0C)
├── vulnerability_research_exploitation/   # Windows 7 assessment, Metasploit basics and scripting
├── scripting_cyber/                       # Ruby (0x00) and Python (0x01) scripting
├── privilege_escalation_security_shells/  # shells and privilege escalation labs
├── security_policy_analysis/              # policy drafting (AUP, password, incident response, data classification)
├── threat-modeling-fundamentals/          # STRIDE / DREAD threat models for four systems
├── Pentesting_Contracts/                  # rules of engagement, scope, compliance
├── csacademy3rdpart/                      # interview preparation material
├── risk0.md ... risk6.md                  # risk assessment series (see below)
├── *.pdf, nessus                          # Nessus lab reports
└── README.md
```

### Risk assessment series

| File | Topic |
|---|---|
| `risk0.md` | Risk fundamentals: SLE/ALE for a SQL injection vulnerability at TechCorp |
| `risk1.md` | SecureBank online-banking risk register |
| `risk2.md` | CVSS v3.1 assessment and financial metrics |
| `risk3.md` | Risk evaluation with cost-benefit analysis |
| `risk4.md` | FAIR quantitative analysis of data breach risk |
| `risk5.md` | Defense-in-depth mitigation plan for SQL injection |
| `risk6.md` | Executive quarterly risk dashboard |

### Nessus lab reports (PDF, repository root)

- Web Application Scan on DVWA – Nessus Essentials Report
- Lab Report: Credentialed Scan & Local System Audit
- Nessus Basic Network Scan vs Web Application Tests – Comparative Analysis
- Remediation, Re-scan & Risk Reporting – Metasploitable 2

## Tools & Technologies

Tools used across the scripts and reports in this repository:

| Category | Tools & Technologies |
|---|---|
| Operating Systems | Kali Linux, Linux (Debian/Ubuntu and RHEL-family concepts), Windows 7 lab VM |
| Programming | Bash, Python 3 (`requests`, `beautifulsoup4`, `dnspython`, `socket`), Ruby |
| Network Scanning & Recon | Nmap, `subfinder`, `whois`, `dig`/`nslookup`, `tcpdump`, `hping3` |
| Web Security | Burp Suite, `curl` |
| Password Cracking & Crypto | John the Ripper, hashcat, OpenSSL, `sha*sum` |
| Exploitation | Metasploit Framework, `msfvenom` |
| Vulnerability Assessment | Nessus, Lynis, CVSS, FAIR |
| Hardening & Access Control | `iptables`, `ufw`, `sshd_config`, SELinux, AppArmor |
| Development | Git, GitHub, Visual Studio Code |
| Networking | TCP/IP, DNS, TLS, VPN, OpenVPN |

## Learning Objectives

Through these projects, I aim to:

1. Develop practical cybersecurity and information security skills.
2. Understand common vulnerabilities and security threats.
3. Improve programming and scripting capabilities.
4. Gain experience with industry-standard security tools.
5. Strengthen analytical thinking and technical problem-solving.
6. Build a documented portfolio demonstrating continuous professional development.

## Disclaimer

All projects and exercises in this repository are intended for educational purposes and authorized security testing only.

Any security testing, vulnerability assessment, or exploitation activities should be conducted exclusively in controlled lab environments or on systems for which explicit authorization has been granted.

## Acknowledgements

Special thanks to **Cybersecurity Academy Luxembourg** for providing the learning environment and practical opportunities to develop cybersecurity knowledge and technical skills.

---

**Author:** Ciprian Alexandru  
**Program:** Cybersecurity Academy Luxembourg  
**LinkedIn:** [linkedin.com/in/ciprian-alexandru-dusmanescu-51495730](https://www.linkedin.com/in/ciprian-alexandru-dusmanescu-51495730/)

*Continuous learning. Practical skills. Secure digital environments.*
