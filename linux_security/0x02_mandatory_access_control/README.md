# Mandatory Access Control (SELinux / AppArmor)

Eight one-line scripts for inspecting and configuring mandatory access control.
Seven target **SELinux** (`sestatus`, `semanage`, `setsebool`, RHEL/Fedora family);
`1-security_match.sh` targets **AppArmor** (`aa-status`, Ubuntu/SUSE), so the two cannot
both succeed on the same machine.

| File | Command | Purpose |
|---|---|---|
| `0-analyse_mode.sh` | `sestatus \| grep "SELinux status"` | Shows whether SELinux is enabled |
| `1-security_match.sh` | `sudo aa-status` | AppArmor profiles and their modes |
| `2-list_http.sh` | `semanage port -l \| grep http` | SELinux port types related to HTTP |
| `3-add_port.sh` | `semanage port -a -t http_port_t -p tcp 81` | Allow web servers to use TCP port 81 |
| `4-list_user.sh` | `semanage user -l` | SELinux users and their roles |
| `5-add_selinux.sh` | `semanage login -a -s user_u $1` | Map a Linux login to the confined `user_u` |
| `6-list_booleans.sh` | `semanage boolean -l` | List SELinux booleans |
| `7-set_sendmail.sh` | `setsebool -P httpd_can_sendmail on` | Persistently let Apache send mail |

```bash
sudo ./3-add_port.sh
sudo ./5-add_selinux.sh alice
```

## Notes

- `3-add_port.sh` hard-codes port 81.
- `7-set_sendmail.sh` is committed without the executable bit (mode 644); run it with
  `bash 7-set_sendmail.sh` or `chmod +x`.
- `semanage` and `setsebool` need root.
