# Nmap Live Host Discovery

Each script runs an `nmap -sn` (ping scan, no port scan) with a different probe type to
find which hosts are up. All take the target (IP or CIDR) as `$1` and use `sudo`, since
raw-packet probes need root.

| File | Probe | Flag |
|---|---|---|
| `0-arp_scan.sh` | ARP request (local network only) | `-PR` |
| `1-icmp_echo_scan.sh` | ICMP echo (classic ping) | `-PE` |
| `2-icmp_timestamp_scan.sh` | ICMP timestamp request | `-PP` |
| `3-icmp_address_mask_scan.sh` | ICMP address-mask request | `-PM` |
| `4-tcp_syn_ping.sh` | TCP SYN to ports 22, 80, 443 | `-PS22,80,443` |
| `5-tcp_ack_ping.sh` | TCP ACK to ports 22, 80, 443 | `-PA22,80,443` |
| `6-udp_ping_scan.sh` | UDP to ports 53, 161, 162 | `-PU53,161,162` |
| `100-flag.txt` | Flag captured in the lab | – |

```bash
./0-arp_scan.sh 192.168.1.0/24
./4-tcp_syn_ping.sh 10.10.0.0/24
```

Different probes bypass different filters: ICMP is often blocked, while TCP probes to common
ports and ARP on the local segment are more reliable.
