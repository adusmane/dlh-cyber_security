# Upload Vulnerabilities

| File | Content |
|---|---|
| `0-target.txt` | Hostname of the vulnerable upload target used in the lab |
| `1-flag.txt` | Flag for task 1 |
| `2-flag.txt`, `3-flag.txt`, `4-flag.txt` | Flags for tasks 2 to 4 |

Insecure file upload lets an attacker place unexpected content (scripts, oversized files,
mislabeled types) on the server. Defenses include allow-listing extensions and MIME types,
renaming files, storing uploads outside the web root and scanning content.
