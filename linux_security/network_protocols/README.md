# Network Protocols: Firewall, Hardening and Service Audits

Scripts that audit and harden a Linux host's network services, plus two answer files
about HTTP/HTTPS and TLS.

| File | What it does |
|---|---|
| `0-iptables.sh` | Lists iptables rules numerically, with counters and line numbers (committed as mode 644) |
| `1-firewall.sh` | Sets the default `INPUT` policy to `DROP`, allows SSH and appends a catch-all `DROP` |
| `2-harden.sh` | Finds world-writable directories on the root filesystem (`-xdev`), removes `o+w` and prints them |
| `3-identify.sh` | Runs `sudo lynis audit system` to identify weaknesses |
| `4-audit.sh` | Prints the active (non-comment) security-relevant directives of `/etc/ssh/sshd_config` |
| `5-sshd_config` | Hardened SSH settings: `Protocol 2`, no root login, no password or empty-password auth, public keys on, no X11 forwarding, port `2222` |
| `6-nfs.sh` | Lists NFS exports of a host with `showmount -e` |
| `7-snmp.sh` | Finds `public` community strings in `/etc/snmp/snmpd.conf` |
| `8-smtp.sh` | Shows Postfix TLS settings from `/etc/postfix/main.cf`, or "STARTTLS not configured" |
| `9-tls_version.txt` | JSON answer: TLS 1.0/1.1 not supported, 1.2/1.3 supported, with the negotiated ciphers |
| `10-cipher.sh` | Enumerates TLS ciphers of a host on port 443 with `nmap --script ssl-enum-ciphers` |
| `11-http_https.txt` | JSON answer comparing an HTTP and an HTTPS site (padlock, warning, protocol, default ports) |
| `12-dos.sh` | SYN flood with random source addresses against port 80 using `hping3` |

```bash
sudo ./1-firewall.sh
./6-nfs.sh 10.0.0.5
./10-cipher.sh example.com
```

## Notes

- `1-firewall.sh` applies the default-drop policy before allowing SSH and does not allow
  loopback or established connections, so run it from a console, not an SSH session.
- `5-sshd_config` begins with a `#!/bin/bash` line and has mode 755; it is meant to be read
  or copied into `/etc/ssh/sshd_config`, not executed.
- `12-dos.sh` is for an isolated lab target only; flooding systems you do not own is illegal.
