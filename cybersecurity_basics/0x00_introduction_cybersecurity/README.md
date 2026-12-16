# Introduction to Cyber Security

Five small Bash scripts covering everyday security tasks: identifying the OS, generating
secrets, verifying file integrity, creating SSH keys and inspecting running processes.

> The course platform requires a quiz to be solved (100% required, wrong answers can be
> redone) before the tasks unlock. The exercises themselves can be passed with 80%.

## Scripts

| File | What it does | How it works | Usage |
|---|---|---|---|
| `0-release.sh` | Prints the Linux distribution name | `lsb_release -is` | `./0-release.sh` |
| `1-gen_password.sh` | Generates a random alphanumeric password | reads `/dev/urandom`, keeps `[:alnum:]` characters, cuts to the requested length (no trailing newline) | `./1-gen_password.sh 16` |
| `2-sha256_validator.sh` | Checks that a file matches a SHA256 hash | feeds `"<hash>  <file>"` to `sha256sum -c`, so the exit status reflects the result | `./2-sha256_validator.sh file.iso <sha256>` |
| `3-gen_key.sh` | Creates a 4096-bit RSA SSH key pair | `ssh-keygen -t rsa -b 4096 -f <path> -N ""` (empty passphrase) | `./3-gen_key.sh ~/.ssh/lab_key` |
| `4-root_process.sh` | Lists the processes of a given user | `ps aux`, keeps lines starting with the user name and drops entries whose VSZ and RSS are 0 (kernel threads) | `./4-root_process.sh root` |

`.test_file` is a one-character fixture file used while testing the shell tasks.

## Requirements

`bash`, `lsb-release`, `coreutils` (`sha256sum`, `tr`), `openssh-client`, `procps`.

## Notes

- The key generator uses no passphrase, so protect the private key file (`chmod 600`) and
  use it only for lab machines.
- The password generator prints without a newline, which is convenient for command
  substitution: `PASS=$(./1-gen_password.sh 20)`.
