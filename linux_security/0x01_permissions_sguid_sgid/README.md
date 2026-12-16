# Permissions, SUID and SGID

Ten `find`/user-management scripts about Linux file permissions and privilege escalation
risk. Scripts `0`, `1` and `2` modify the system and need root.

## Learning objectives

- User/group/other permission classes; `chmod`, `chown`, `chgrp`, `sudo`, `su`
- What setuid and setgid do and why SUID/SGID files are a classic privilege-escalation vector
- Best practices for permissions, auditing changes and `umask`

## Scripts

| File | What it does | Usage |
|---|---|---|
| `0-add_user.sh` | Creates a user (home dir, `/bin/sh`) and sets the password with `chpasswd` | `sudo ./0-add_user.sh bob 'S3cret!'` |
| `1-add_group.sh` | Creates a group, assigns it to a file and sets mode `750` | `sudo ./1-add_group.sh devs /srv/app` |
| `2-sudo_nopass.sh` | Appends `<user> ALL=(ALL) NOPASSWD: ALL` to `/etc/sudoers` | `sudo ./2-sudo_nopass.sh bob` |
| `3-find_files.sh` | Finds files with the SUID bit and prints `ls -l` for each | `./3-find_files.sh /usr/bin` |
| `4-find_suid.sh` | Lists regular files with SUID set (`-perm /4000`) | `./4-find_suid.sh /usr` |
| `5-find_sgid.sh` | Lists regular files with SGID set (`-perm /2000`) | `./5-find_sgid.sh /usr` |
| `6-check_files.sh` | SUID **or** SGID files modified in the last 24 hours, detailed listing | `./6-check_files.sh /` |
| `7-file_read.sh` | Sets `o=r` (read-only for others) on every regular file under a directory | `./7-file_read.sh ./data` |
| `8-change_user.sh` | Changes owner from `user2` to `user3` for files in a directory | `sudo ./8-change_user.sh /srv/app` |
| `9-empty_file.sh` | Gives `777` to every empty regular file in a directory | `./9-empty_file.sh ./data` |

## Notes

- `2-sudo_nopass.sh` edits `/etc/sudoers` directly. A syntax error there breaks `sudo`;
  safer practice is a validated drop-in (`visudo -f /etc/sudoers.d/<user>`).
- `8-change_user.sh` has `user2` and `user3` hard-coded, as in the exercise statement.
- `9-empty_file.sh` makes files world-writable on purpose (exercise requirement); do not
  use it on real data.
- Requires 80% to pass the exercises.
