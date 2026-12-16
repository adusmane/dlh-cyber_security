# Linux Security Basics

Eight Bash scripts that wrap the standard Linux tools for monitoring, firewalling and
auditing a host. Most call `sudo` internally.

## Learning objectives

- Linux structure, the FHS and what the main directories are for
- Protecting files and directories; monitoring and investigating system activity
- Managing a firewall (`iptables`, `ufw`) and spotting/terminating malicious processes
- Using `ps`, `kill`, `netstat`, `ss`, `nmap`, `lynis` and `tcpdump`

## Scripts

| File | Command | Purpose |
|---|---|---|
| `0-login.sh` | `sudo last -5 -F "$1"` | Last 5 login sessions of a user, with full timestamps |
| `1-active-connections.sh` | `sudo ss -tanp` | TCP sockets (all states) with owning process |
| `2-incoming_connections.sh` | `sudo ufw allow 80/tcp` | Allow incoming TCP traffic on port 80 |
| `3-firewall_rules.sh` | `sudo iptables -L -v` | List firewall rules with packet counters |
| `4-network_services.sh` | `sudo netstat -tulpn` | Listening TCP/UDP sockets, ports and processes |
| `5-audit_system.sh` | `sudo lynis audit system` | Full system security audit |
| `6-capture_analyze.sh` | `sudo tcpdump -c5` | Capture and print 5 packets |
| `7-scan.sh` | `sudo nmap -sn "$1"` | Ping scan of a subnet to find live hosts |

```bash
./0-login.sh alice
./7-scan.sh 192.168.1.0/24
```

## Notes

- `3-firewall_rules.sh` lists the default `filter` table. The task text mentions the
  security table; that one would need `iptables -t security -L -v`.
- `7-scan.sh` only discovers hosts (`-sn`, no port scan). Scan only networks you own or
  are authorized to test.
