# Web Security 0x0C: Cross-Site Scripting (NexusShop)

| File | Content |
|---|---|
| `0-flag.txt`, `2-flag.txt` to `7-flag.txt` | Flags for the XSS challenge tasks (there is no file for task 1) |
| `SECURITY_REPORT.md` | Penetration-test report for the NexusShop lab application (assessment date 2 November 2026) |

The report documents seven XSS findings: reflected XSS in search, reflected input in a
JavaScript sorting context, stored XSS in product reviews, user profiles and Markdown
descriptions, and DOM XSS through URL fragment and `postMessage` handling. It also contains
cross-cutting observations, a prioritized remediation plan and retest requirements. Overall
risk is rated High.
