# IDOR (Insecure Direct Object Reference)

| File | Content |
|---|---|
| `0-flag.txt` to `3-flag.txt` | Flags for tasks 0 to 3 |
| `0.png` to `6.png` | Seven supporting screenshots |
| `CyberBank IDOR Vulnerability Assessment Report.pdf` | Formal assessment report on the CyberBank application |

IDOR happens when an application exposes object identifiers (account IDs, file names) and does
not check that the requester owns them. The fix is a server-side authorization check on every
object access.
