# Passive Reconnaissance

Gathering information about a target (the Holberton School domain) without touching its
systems: WHOIS, DNS records and certificate/subdomain data.

| File | What it does | Usage |
|---|---|---|
| `0-whois.sh` | Runs `whois` and prints the Registrant, Admin and Tech contact blocks (from `Registrant Name:` to `Tech Email:`) reformatted with `awk` | `./0-whois.sh example.com` |
| `1-a_record.sh` | Prints the IPv4 address(es) of a domain (`nslookup -type=A`, filtered to the answer lines) | `./1-a_record.sh example.com` |
| `2-mx_record.sh` | Shows mail exchangers (`nslookup -type=MX`) | `./2-mx_record.sh example.com` |
| `3-txt_record.sh` | Shows TXT records, e.g. SPF/verification entries (`nslookup -type=TXT`) | `./3-txt_record.sh example.com` |
| `4-dig_all.sh` | Returns all record types the resolver exposes (`dig <domain> any +noall +answer`) | `./4-dig_all.sh example.com` |
| `5-subfinder.sh` | Enumerates subdomains with `subfinder` (`-silent -nW -oI`: no wildcards, include IPs) and saves them to `<domain>.txt` | `./5-subfinder.sh example.com` |
| `holbertonschool_report.md` | Written report: IP ranges and inferred CIDRs, discovered subdomains, technologies (web servers, TLS certificates, cloud), security headers, HTTP response analysis, summary and a Shodan command reference | – |
| `100-flag.txt`, `101-flag.txt`, `102-flag.txt` | Flags captured in the platform's recon lab | – |

## Requirements

`whois`, `dnsutils` (`nslookup`, `dig`), `subfinder`.

Everything here queries public data sources only; no packets are sent to the target's
application ports.
