# Web Application Security: Web Fundamentals

## `1-host_header_injection.sh`

Sends a POST request with a forged `Host` header, the basic probe for Host header injection
(for example password-reset poisoning or cache poisoning).

```bash
./1-host_header_injection.sh <fake_host> <url> <post_data>
./1-host_header_injection.sh attacker.example http://target.lab/reset "email=user@lab.test"
```

It runs `curl -X POST "$2" -H "Host: $1" -d "$3"`: `$1` is the Host value, `$2` the URL and
`$3` the request body. Test only applications you are authorized to assess.
