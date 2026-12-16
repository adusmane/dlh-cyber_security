# Active Reconnaissance

Answers from a hands-on lab where the target is probed directly (port scan, service
fingerprinting, SQL-injection discovery and directory brute-forcing). The module has no
scripts; each file is the answer submitted for one task.

| File | Content |
|---|---|
| `0-ports.txt` | Open web port found on the target |
| `1-webserver.txt` | Web server software and version identified |
| `2-injectable.txt` | Endpoint vulnerable to SQL injection |
| `3-database.txt` | Name of the database extracted through the injection |
| `4-tables.txt` | Number of tables in that database |
| `5-hidden_dir.txt` | Hidden directory discovered by content enumeration |
| `100-flag.txt`, `101-flag.txt`, `102-flag.txt` | Flags captured in the lab |

The tasks follow the usual order of an active assessment: port discovery → service
fingerprinting → SQL injection → database enumeration → hidden-content discovery. Targets
are lab machines.
