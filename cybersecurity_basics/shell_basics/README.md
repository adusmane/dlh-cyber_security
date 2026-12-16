# Shell Basics

Six one-line Bash scripts covering navigation and listing. A quiz must be solved on the
platform before the tasks unlock (100% required; wrong answers can be redone); the tasks
themselves can be passed with 80%.

| File | Command | Purpose |
|---|---|---|
| `0-bring_me_home` | `cd ~` | Go to the home directory |
| `1-listfiles` | `ls -l` | List files in long format |
| `2-listmorefiles` | `ls -la` | Same, including hidden files |
| `3-back` | `cd -` | Return to the previous directory |
| `4-lists` | `ls -la . .. /boot` | List the current directory, its parent and `/boot` |
| `5-copy_html` | `cp -u *.html ..` | Copy only new/updated `.html` files to the parent directory |

## Note on `cd`

Scripts run in a child shell, so `0-bring_me_home` and `3-back` do not change the
directory of the shell that launched them. To keep the effect, source them:

```bash
. ./0-bring_me_home
```
