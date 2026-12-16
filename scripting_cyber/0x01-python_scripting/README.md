# Python Scripting for Cybersecurity

Reusable reconnaissance functions written in Python 3. Each file defines a function and is
meant to be imported (the platform's test harness calls them); there is no command-line
entry point.

| File | Function | Returns |
|---|---|---|
| `0-dns_resolver.py` | `resolve_domain_to_ipv4(domain_name)` | IPv4 address string, `None` if the name does not resolve, or the error text for other failures |
| `1-dns_records.py` | `query_dns_records(domain_name)` | dict of `A`, `AAAA`, `MX`, `NS`, `TXT`, `SOA` answers; record types that do not exist are skipped |
| `2-download_page.py` | `download_page(url)` | prettified HTML (BeautifulSoup) or `"Error: ..."` |
| `3-http_headers.py` | `get_http_headers(url)` | `{"status_code": int, "headers": dict}` or `None` on a request error |
| `4-web_crawler.py` | `crawl_website(start_url, max_depth=2)` | set of same-domain `http(s)` URLs reached by following links (5 s timeout per request) |
| `5-port_scanner.py` | `check_port(host, port)` | `True` if a TCP connection succeeds within 2 seconds |

## Example

```python
from importlib import import_module
scanner = import_module("5-port_scanner")
print(scanner.check_port("scanme.nmap.org", 22))
```

## Requirements

```bash
pip install dnspython requests beautifulsoup4
```

Crawl and scan only sites you own or are authorized to test.
