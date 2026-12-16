# OWASP Top 10

| File | Content |
|---|---|
| `1-xor_decoder.sh` | Decodes `{xor}`-prefixed strings: strips the prefix, Base64-decodes, then XORs every byte with `0x5f`. Usage: `./1-xor_decoder.sh '{xor}<encoded>'` |
| `2-flag.txt` | Flag for task 2 |
| `3-flag.txt` | Flag for task 3 |
| `4-vuln.txt` | OWASP category identified for task 4 |

The decoder shows why reversible "encoding" is not encryption: the `{xor}` scheme (single-byte
XOR plus Base64) is undone with one pipeline.
Requires `base64` and `perl`.
