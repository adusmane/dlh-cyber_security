# Ruby Scripting

Twelve Ruby exercises, from basic syntax to small security utilities. Files `0` to `8` define
methods/classes for the platform's test harness to call; `9`, `10` and `11` are runnable
command-line scripts.

| File | What it contains |
|---|---|
| `0-hello_world_function.rb` | `say_hello(str)` prints `Hello, Holberton! from <str>` |
| `1-hello_world_class.rb` | `HelloWorld` class holding a greeting and `print_hello` |
| `2-prime.rb` | `prime(number)` using `Prime.prime?` |
| `3-read_file.rb` | `count_user_ids(path)`: parses a JSON array and counts items per `userId` |
| `4-write_file.rb` | `merge_json_files(file1, file2)`: merges both JSON arrays (file 2's entries first, then file 1's) and writes the result into file 2 as pretty JSON |
| `5-cipher.rb` | `CaesarCipher` with `encrypt`/`decrypt`; keeps case, leaves non-letters unchanged |
| `6-get.rb` | `get_request(url)`: HTTP GET, prints status and pretty-printed JSON body |
| `7-args.rb` | `print_arguments`: prints the numbered command-line arguments |
| `8-post.rb` | `post_request(url, body_params)`: POSTs JSON (HTTPS aware) and prints status and body |
| `9-download_file.rb` | `./9-download_file.rb URL LOCAL_PATH` downloads a file, creating directories as needed |
| `10-password_cracked.rb` | `./10-password_cracked.rb SHA256_HASH DICTIONARY` hashes each dictionary word with SHA256 until it matches |
| `11-cli.rb` | Task manager: `-a TASK` add, `-l` list, `-r INDEX` remove (1-based), `-h` help; tasks are stored in `tasks.txt` |

## Examples

```bash
./9-download_file.rb https://example.com/robots.txt downloads/robots.txt
./10-password_cracked.rb 5e884898da28047151d0e56f8dc6292773603d0d6aabbdd62a11ef721d1542d8 words.txt
./11-cli.rb -a "Patch the web server"
./11-cli.rb -l
```

`11-cli.rb` prints a usage message for invalid options; with no option at all it exits
silently. Requires Ruby 2.7+ (`File.readlines(..., chomp: true)`).
