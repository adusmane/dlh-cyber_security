# Linux Shell: Processes and Signals

Bash scripts that inspect, signal and manage processes. Scripts 4, 7, 9 and `manage_my_process`
run forever, so start them in a second terminal.

| File | What it does |
|---|---|
| `0-what-is-my-pid` | Prints the script's own PID (`echo $$`) |
| `1-list_your_processes` | Lists all processes in user-oriented forest format (`ps auxf`) |
| `2-show_your_bash_pid` | Shows Bash processes by filtering `ps auxf` with `grep bash` |
| `3-show_your_bash_pid_made_easy` | Same result without `ps`: `pgrep -l bash` |
| `4-to_infinity_and_beyond` | Prints "To infinity and beyond" every 2 seconds, forever |
| `5-dont_stop_me_now` | Stops script 4 using `kill` with the PID found by `pgrep -f` |
| `6-stop_me_if_you_can` | Stops script 4 using `pkill -f` (no `kill`/`killall`) |
| `67-stop_me_if_you_can` | Identical copy of script 6 (committed under a different prefix) |
| `7-highlander` | Like script 4, but traps `SIGTERM` and prints "I am invincible!!!" instead of dying |
| `8-beheaded_process` | Targets script 7 with `pkill -f 7-highlander` (sends the default `SIGTERM`, see note below) |
| `9-process_and_pid_file` | Writes its PID to `/tmp/myscript.pid` and loops; `SIGTERM` prints "I hate the kill command", `SIGINT` prints "Y U no love me?!", `SIGQUIT` and `SIGTERM` remove the PID file |
| `manage_my_process` | Daemon-style loop appending "I am alive!" to `/tmp/my_process` every 2 seconds |
| `10-manage_my_process` | `start`/`stop`/`restart` controller for `./manage_my_process`, tracking its PID in `/tmp/my_process.pid` |

## Examples

```bash
./4-to_infinity_and_beyond &     # terminal 1
./5-dont_stop_me_now             # terminal 2: terminates it

./10-manage_my_process start     # run from the directory containing manage_my_process
./10-manage_my_process restart
./10-manage_my_process stop
```

## Notes

- `8-beheaded_process` sends the default `SIGTERM`, which `7-highlander` traps and answers
  with its "I am invincible!!!" message, so the loop keeps running. Use
  `pkill -9 -f 7-highlander` (`SIGKILL`, cannot be trapped) to actually end it.
- `10-manage_my_process` falls back to `pkill -f manage_my_process` when no PID file exists.
