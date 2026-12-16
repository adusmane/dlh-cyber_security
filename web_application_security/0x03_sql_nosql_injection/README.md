# SQL and NoSQL Injection

Answers from the SQL injection and NoSQL injection labs.

| File | Content |
|---|---|
| `0-vuln.txt` | Answer for task 0 (vulnerable item) |
| `1-flag.txt` to `4-flag.txt` | Flags for the SQL injection tasks |
| `5-vuln.txt` | Vulnerable API endpoint identified in the NoSQL injection task (under `/api/a3/nosql_injection/`) |
| `6-flag.txt`, `7-flag.txt` | Flags for the NoSQL injection tasks |

SQL injection alters the structure of a query through unsanitized input; NoSQL injection does
the same against JSON/operator-based queries (for example MongoDB operators). The common fix is
parameterized queries and strict input validation.
