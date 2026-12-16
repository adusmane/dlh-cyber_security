# Advanced Network Enumeration with Nmap

Thirteen scan scripts covering stealth scan types, script-based vulnerability checks and
service enumeration, plus saved results against `scanme.nmap.org` (the host Nmap provides
for testing). Arguments: `$1` target; `$2`/`$3` where noted.

## Scan types

| File | Command essentials | Purpose |
|---|---|---|
| `0-null_scan.sh` | `-sN -p 20,25` | NULL scan (no TCP flags) |
| `1-fin_scan.sh` | `-sF -p 80-85 -f -T2` | FIN scan, fragmented packets, slow timing |
| `2-xmas_scan.sh` | `-sX -p 440-450 --open --packet-trace --reason` | Xmas scan with packet trace |
| `3-maimon_scan.sh` | `-sM -vv -p http,https,ftp,ssh,telnet` | Maimon scan on named services |
| `4-ask_scan.sh` | `-sA --reason --host-timeout 1000ms -p $2` | ACK scan to map firewall rules (`$2` = ports; the file name spells it `ask`) |
| `5-window_scan.sh` | `-sW -p $2 --exclude-ports $3` | Window scan (`$2` = ports, `$3` = excluded ports) |
| `6-custom_scan.sh` | `--scanflags URGACKPSHRSTSYNFIN -p $2` | All-flags scan, output only in `custom_scan.txt` |

## Scripted scans

| File | Command essentials | Output |
|---|---|---|
| `7-nmap_default.sh` | `-sC` | default scripts, to stdout |
| `8-nmap_vulners.sh` | `--script vulners -p 80,443` | CVE lookup for detected versions |
| `9-vuln_scan.sh` | `--script http-vuln-cve2017-5638` | `vuln_scan_results.txt` (Apache Struts check) |
| `10-comprehensive_scan.sh` | `http-vuln-cve2017-5638, ssl-enum-ciphers, ftp-anon` | `comprehensive_scan_results.txt` |
| `11-vulnerability_scan.sh` | `-sV` + `http-vuln*, mysql-vuln*, ftp-vuln*, smtp-vuln*` | `vulnerability_scan_results.txt` |
| `12-service_enumeration.sh` | `-sV --open -A` + `banner, ssl-enum-ciphers, default, smb-enum-domains` | `service_enumeration_results.txt` |

The three `*_results.txt` files in the folder are saved outputs from runs against
`scanme.nmap.org` (scripts 9, 10 and 11).

```bash
./0-null_scan.sh scanme.nmap.org
./4-ask_scan.sh scanme.nmap.org 22,80,443
./5-window_scan.sh scanme.nmap.org 1-1000 22
```

Scripts 0 to 6 use `sudo` (raw packets). Scan only hosts you are authorized to test.
