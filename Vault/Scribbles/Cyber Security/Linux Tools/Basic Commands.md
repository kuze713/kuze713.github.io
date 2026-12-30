# Secure Shell (ssh)

![ssh picture|right|200](https://imgs.search.brave.com/eLRnZUUTAnJJRfiMfQwMKcsmOeKZddbozuy-X9_RS28/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly90My5m/dGNkbi5uZXQvanBn/LzIwLzA0Lzk5Lzg4/LzM2MF9GXzIwMDQ5/OTg4NDFfRW1GOExE/NTMzUG9ybFdqbkU3/SkFIVmNJYTdMZ1gx/UTUuanBn)

<u>SSH (Secure Shell)</u> is a protocol for securely <u>connecting to and operating a remote computer over a network</u>. It encrypts the connection and is commonly used to administer servers or <u>transfer files</u>.

## SSH Syntax Structure

```
ssh [options] [user@]hostname [command]
```

| Part        | Required? | Details                                                           |
| ----------- | --------- | ----------------------------------------------------------------- |
| `ssh`       | yes       | The command itself                                                |
| `[options]` | no        | Any combination of flags (see tables above)                       |
| `[user@]`   | no        | Remote username; defaults to your **local** username if omitted   |
| `hostname`  | yes       | Domain, IP, or a `Host` alias from `~/.ssh/config`                |
| `[command]` | no        | Remote command to run; if omitted, opens an **interactive shell** |

## Common Patterns

### 1. Interactive login

```
ssh user@example.com
ssh -p 2222 user@example.com
ssh -i ~/.ssh/id_ed25519 user@example.com
```

### 2. Run a remote command (no shell)

```
ssh user@example.com "uptime"
ssh user@example.com "cd /var/www && ls -la"
ssh -t user@example.com "sudo systemctl restart nginx"   # -t for pty (sudo)
```

## Options

| Option             | Example                              | What is does?                                                                            |
| ------------------ | ------------------------------------ | ---------------------------------------------------------------------------------------- |
| `-p port`          | `ssh -p 2222 user@host`              | Connect to port 2222 instead of the default 22. [[Bandit#Level 0\|Practise]]             |
| `-i identity_file` | `ssh -i ~/.ssh/id_ed25519 user@host` | Use a specific private key for authentication. [[Bandit#Level 13 → Level 14\|Practise]]  |

# SCP (Secure Copy)

SCP copies files over SSH. The syntax mirrors `cp` — **source first, destination second** — with `user@host:` marking the remote side.

```
scp [options] [[user@]host:]source [[user@]host:]destination
```

## Common examples

| Task                | Command                                             |
| ------------------- | --------------------------------------------------- |
| Upload a file       | `scp file.txt user@host:/tmp/`                      |
| Download a file     | `scp user@host:/tmp/file.txt .`                     |
| Copy a directory    | `scp -r dir/ user@host:/tmp/`                       |
| Between two remotes | `scp user1@host1:/path user2@host2:/path`           |
| Custom port         | `scp -P 2222 file.txt user@host:/tmp/`              |
| Specific key        | `scp -i ~/.ssh/id_ed25519 file.txt user@host:/tmp/` |

### Key options

| Flag        | Meaning                                                 |
| ----------- | ------------------------------------------------------- |
| `-r`        | Recursive (directories)                                 |
| `-P <port>` | SSH port (**uppercase P** — lowercase `-p` is preserve) |
| `-C`        | Compress during transfer                                |
| `-i <key>`  | Identity (private key) file                             |


# ls (listing contents)

`ls` <u>displays files and directories in a given path</u>. Without arguments, it shows the current directory. 

```bash
ls                    # basic listing
ls -l                 # long format (permissions, owner, size, date)
ls -a                 # show hidden files (dotfiles)
ls -la                # combination: long format + hidden files
ls /path/to/dir       # list specific directory
```

![ls summary pic](https://i.redd.it/6w4jkbaybf461.png)

## Linux permission numbers

| Number | Permission             |
| ------ | ---------------------- |
| `0`    | No permission          |
| `1`    | Execute (x)            |
| `2`    | Write (w)              |
| `3`    | Write + Execute        |
| `4`    | Read (r)               |
| `5`    | Read + Execute         |
| `6`    | Read + Write           |
| `7`    | Read + Write + Execute |

## File size units

| Unit        | `c`   | `k`                   | `M`       | `G`       |
| ----------- | ----- | --------------------- | --------- | --------- |
| **Meaning** | Bytes | Kibibytes(1024 bytes) | Mebibytes | Gibibytes |


# cat (concatenate)

![cat image|left|200](https://imgs.search.brave.com/Y-pWTtXnmzD56tLJwGKw3DV4Iw4XbxmeVAgihxqCWF4/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly9tZWRp/YS5nZXR0eWltYWdl/cy5jb20vaWQvMTQ4/NjY1ODcyMC92ZWN0/b3IvY3V0ZS1jYXQt/aWNvbi1saW5lLWFy/dC5qcGc_cz02MTJ4/NjEyJnc9MCZrPTIw/JmM9U2ZpeG9rRFdZ/T2pZVEs5MUthcTM2/NkNNTUdNOFlHUk5p/Sk9oLVV3b2Y2az0)

`cat` reads files and ==prints=={green} them to standard output.

Common syntex:
```bash
cat file-name
```
<u>N.B.: file can be of any format no problem unless it is binary file.</u>

Some times a files contain large contents. `cat filename` can overflow your terminal as well as your brain. <u>To see large content files in less space (only that can be seen in your current window dimention) and see the rest via arrow key control use</u> [[Basic Commands#less (view large files efficiently)|less]] command.

## cat as Text Editor (alternative of nano)

Write this in the terminal
```bash
cat > file-name
```
and press `enter`. Carsor will stuck in the terminal. Type text need to write in the file. 
==After finishing writing press=={yellow} `ctrl + c`.

### Example
Firstly there is no file named `new-file.txt`. 
```bash
└─$ ls -lha
total 8.0K
drwxrwxr-x 2 oreki oreki 4.0K Nov  4 22:19 .
drwxr-xr-x 7 oreki oreki 4.0K Nov  4 22:19 ..
```

Now let's create the file `new-file.txt` using cat.
```bash
└─$ cat > new-file.txt              
this is a file created using cat command.
^C
```
`^C`: in the terminal `ctrl + c` has been pressed. 

Now we have a file named `new-file.txt`.
```bash
└─$ ls -lha
total 12K
drwxrwxr-x 2 oreki oreki 4.0K Nov  4 22:20 .
drwxr-xr-x 7 oreki oreki 4.0K Nov  4 22:19 ..
-rw-rw-r-- 1 oreki oreki   42 Nov  4 22:20 new-file.txt
```

Let's see the contents it has
```bash
└─$ cat new-file.txt 
this is a file created using cat command.
```
<u>N.B.: </u>`^C` <u>not in the file, that is for closing the cat text editor.</u>

## cat as concatenating files (actual cat work)
`cat` in the terminal is short for **concatenate**, which means "to join or link together in a series."
```bash
cat file1.txt file2.txt > combined.txt
```
It got its name because printing a file's contents to the screen is essentially what happens when you concatenate a single file "onto" standard output. So when you run `cat notes.txt`, you're technically concatenating the file with your display output.
# less (view large files efficiently)

![less command|right|200](https://imgs.search.brave.com/FXbxMAUfe2d81EtgqT5tr1ocgGTL8YefBd8utcCjknY/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly9zdGF0/aWMudGhlZ2Vla3N0/dWZmLmNvbS93cC1j/b250ZW50L3VwbG9h/ZHMvMjAwOS8wNC9s/aW51eC1sZXNzLWNv/bW1hbmQtMzAweDE4/MC5qcGc)

The `less` command is an essential tool for ==viewing large files efficiently==—it's essentially a pager that lets you <u>scroll through file contents one screen at a time without loading the entire file</u> into memory.

Common Syntex
```bash
less [options] filename
```

Useage
```bash
less file.txt             # View a file
less /path/to/large.log   # Scroll through a big log file
less -N file.txt          # Show line numbers
less file1.txt file2.txt  # View multiple files sequentially
```

# cd (changing directory)

![cd command pic|left|200](https://imgs.search.brave.com/tiykMaGrLg4G1ZcBRYOgw4NqgUzG34tfswjv6mLA40E/rs:fit:860:0:0:0/g:ce/aHR0cHM6Ly9saW51/eGl6ZS5jb20vcG9z/dC9saW51eC1jZC1j/b21tYW5kL2ZlYXR1/cmVkX2h1XzVjYjk5/MDQ3MmMxYTc4MTIu/anBn)

It is used to ==navigate== between directories (folders) in the terminal.
```bash
cd path_to_directory
```


| Command                   | Function                                     |
| ------------------------- | -------------------------------------------- |
| `cd` or `cd ~`            | Go to your home directory                    |
| `cd /`                    | Go to the root directory                     |
| `cd ..`                   | Go one directory backward (parent directory) |
| `cd -`                    | Return to the previous working directory     |
| `cd /home/kali/Downloads` | Go to the specified absolute path            |
| `cd Documents/Projects`   | Go to the specified relative path            |

- <u>Absolute path</u>: Starts from the root directory `/`.
- <u>Relative path</u>: Starts from your current directory.

## pwd (<u>present working directory</u>)

Check your current directory. 
```bash
pwd
```

# file

![file image|right|200](https://imgs.search.brave.com/-oXArPV3_Xq2IwrQUMHzs9z_b_1DetXDFSdLlurpR48/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly9pbWcu/bWFnbmlmaWMuY29t/L3ByZW1pdW0tdmVj/dG9yL2NvbG9yZnVs/LWNhcnRvb24tZmls/ZS1mb2xkZXItaWNv/bi12ZWN0b3ItaWxs/dXN0cmF0aW9uXzEz/OTcyNjQtNTcwMC5q/cGc_c2VtdD1haXNf/aHlicmlkJnc9NzQw/JnE9ODA)

The `file` command is used to identify the ==actual type of a file== by examining its contents. Extensions are the biggest lie we till know about. Even if you have an extension `.txt` still it can be  a `.pdf` file. `file` command reveals the truth.

```bash
file filename
```

## Information given by file

```bash
$ file maybehere00/-file1
maybehere00/-file1: ASCII text, with very long lines (1038)
```

| Word / Part            | Meaning                                                                                |
| ---------------------- | -------------------------------------------------------------------------------------- |
| `maybehere00`          | Directory name where the file is located.                                              |
| `/`                    | Separates the directory from the filename.                                             |
| `-file1`               | Name of the file.                                                                      |
| `:`                    | Separates the filename from its description.                                           |
| `ASCII`                | Human-readable                                                                         |
| `text`                 | Indicates the file contains readable text rather than being identified as binary data. |
| `with very long lines` | file description to additional information.                                            |
| `(1038)`               | The reported line length is approximately 1038 characters.                             |

# clear (cleaning terminal screen)
![broom pic|right|200](https://imgs.search.brave.com/8izRCAaH6iOnPxj57z9Em5-bAUwQgSP9t9zRbHOPa0Q/rs:fit:860:0:0:0/g:ce/aHR0cHM6Ly9zdGF0/aWMudmVjdGVlenku/Y29tL3N5c3RlbS9y/ZXNvdXJjZXMvdGh1/bWJuYWlscy8wMTgv/NzE1LzM5OS9zbWFs/bC95b3VuZy13b21h/bi13aXRoLWEtYnJv/b20tcGhvdG8uanBn)

The `clear` command <u>clears the visible terminal screen</u>. Syntex:
```bash
clear
```

N.B.: `reset` can feels like the same way but Remember:
- `clear` = Clean the screen.
- `reset` = Reinitialize the terminal.

# find (finding something)

![find image](https://imgs.search.brave.com/MxHW2afU833okT0jYTipWpAL1TUOzeE1SGkIVDzmn3Y/rs:fit:0:180:1:0/g:ce/aHR0cHM6Ly93d3cu/c2h1dHRlcnN0b2Nr/LmNvbS9pbWFnZS12/ZWN0b3IvcGVvcGxl/LXNlYXJjaGluZy1t/YWduaWZ5aW5nLWds/YXNzLWJpbm9jdWxh/cnMtMjYwbnctMjI4/MjIxNzU0MS5qcGc)

The `find` command is used to ==search for files and directories== based on <u>name, type, size, permissions, and other conditions</u>. 

**Basic Syntax**
```bash
find [path] [options] [expression]
```

## Common find options

| Option        | Purpose                      | Example                               |
| ------------- | ---------------------------- | ------------------------------------- |
| `-name`       | Search by filename           | `find . -name "test.txt"`             |
| `-iname`      | Case-insensitive name search | `find . -iname "test.txt"`            |
| `-type f`     | Search regular files         | `find . -type f`                      |
| `-type d`     | Search directories           | `find . -type d`                      |
| `-size`       | Search by file size          | `find . -size 1033c`                  |
| `-empty`      | Find empty files/directories | `find . -empty`                       |
| `-perm`       | Search by permissions        | `find . -perm 644`                    |
| `-user`       | Search by owner              | `find . -user kali`                   |
| `-group`      | Search by group              | `find . -group cicada`                |
| `-mtime`      | Search by modification time  | `find . -mtime -7`                    |
| `-maxdepth`   | Limit search depth           | `find . -maxdepth 2`                  |
| `2>/dev/null` | Hide error messages          | `find . -name "test.txt" 2>/dev/null` |

## Options

### -size

The `-size` option supports these units:

Examples:
```bash
find . -size 1033c
find . -size 1k
find . -size +1M
find . -size -10k
```

- `1033c` = Exactly 1033 bytes.
- `+1M` = More than 1 MiB.
- `-10k` = Less than 10 KiB.

### -perm (All specified permissions)

The golden rule to remember:
- No symbol = Exact match.
- `-` = All specified bits must match.
- `/` = At least one specified bit must match.

> [!help]- Know when to use normal, minus, slash with `-perm` option
> <u>Understand 755</u>
> ```text
> 755 = rwx r-x r-x
>       7   5   5
>       │   │   │
>      User Group Others
> ```
> - `7` = Read + Write + Execute
> - `5` = Read + Execute
> - `5` = Read + Execute
> 
> ==Normal==: `-perm 755`
> ```bash
> find . -type f -perm 755
> ```
> Meaning: Find files with exactly `755` permissions.
> 
> ```text
> (user contains EXACTLY bits of 7)
> AND
> (group contains EXACTLY bits of 5)
> AND
> (others contain EXACTLY bits of 5)
> ```
> 
> | File permission | Result  |
> | --------------- | ------- |
> | `755`           | Match   |
> | `754`           | Nomatch |
> | `777`           | Nomatch |
> | `700`           | Nomatch |
> 
> Only exactly `755` matches.
> 
> ==Minus==: `-perm -755`
> ```bash
> find . -type f -perm -755
> ```
> Meaning: Find files that have ALL permission bits specified in `755`.
> 
> ```text
> (user contains ALL bits of 7)
> AND
> (group contains ALL bits of 5)
> AND
> (others contain ALL bits of 5)
> ```
> 
> |File permission|Result|
> |---|---|
> |`755`|Match|
> |`754`|Nomatch|
> |`777`|Match|
> |`700`|Nomatch|
> |`775`|Match|
> 
> Why does `777` match? Because it has all the permissions required by `755`, plus extra permissions.
> 
> ==Slash==: `-perm /755`
> ```bash
> find . -type f -perm /755
> ```
> Meaning: Find files that have AT LEAST ONE permission bit specified in `755`.
> 
> ```text
> (user contains ANY bit of 7)
> OR
> (group contains ANY bit of 5)
> OR
> (others contain ANY bit of 5)
> ```
> 
> |File permission|Result|
> |---|---|
> |`755`|Match|
> |`754`|Match|
> |`777`|Match|
> |`700`|Match|
> |`644`|Match|
> |`000`|Nomatch|
> 
> Even `644` matches because it shares some permission bits with `755`.

## Meaning of `2>/dev/null`

This is used to ==hide error messages==, such as permission-denied messages.

Example:

```bash
find / -type f -size 1033c 2>/dev/null
```

Explanation:

|Part|Meaning|
|---|---|
|`2`|Standard error (stderr)|
|`>`|Redirect output|
|`/dev/null`|Discards the output|

> In short: `2>/dev/null` <u>hides error messages without hiding normal search results</u>.

# shell operators

They control whether commands run in the background, how commands connect, or where input and output go. 

## Running commands

- `command &` — starts `command` in the background, so the shell prompt returns while it runs. Its output may still appear in your terminal unless redirected.
- `command1 && command2` — runs `command2` **only if** `command1` succeeds (exits with status `0`).
- `command1 ; command2` — runs `command2` after `command1` finishes, whether or not the first command succeeded.
- `command1 || command2` — runs `command2` **only if** `command1` fails (exits with a nonzero status).
- `command1 | command2` — sends the first command’s output into the second command’s input. This is called a **pipe**.

Example: `mkdir notes && cd notes` changes into `notes` only if creating the directory succeeds.

## Redirecting input and output

- `command > file` — sends standard output to `file`, replacing its contents if it already exists.
- `command >> file` — appends standard output to the end of `file`.
- `command < file` — takes standard input from `file`.
- `command 2> file` — sends error output to `file`.
- `command > file 2>&1` — sends both standard output and error output to `file` in Bash. Order matters: `> file 2>&1` redirects both; `2>&1 > file` does not have the same effect.
	- `command &> file` — Bash shorthand for sending both standard output and error output to `file`.

### Here-documents and here-strings

- `command <<EOF ... EOF` — supplies the lines between the markers as standard input to the command. `EOF` is just a marker name; it must match at the end.

  ```bash
  cat <<EOF
  first line
  second line
  EOF
  ```

- `command <<< "text"` — Bash here-string: supplies that text, followed by a newline, as standard input.

## A few other useful forms

- `$(command)` — runs a command and substitutes its output into the surrounding command. Example: `echo "Today is $(date)"`.
- `*`, `?`, and `[abc]` — filename patterns: `*` matches any sequence of characters, `?` matches one character, and `[abc]` matches one character from the set.
- `\` — escapes the next character, often preventing the shell from treating it as an operator. For example, `echo 'A \&\& B'` prints the symbols rather than chaining commands.
- `2>/dev/null` — discards error output; `/dev/null` is a special sink on Unix-like systems.

> [!warning]
> Be cautious with `>`: it can overwrite a file immediately. For commands you’re unsure about, inspect the command first and use a test file or a non-destructive option where possible.

# grep (Global Regular Expression Print)

![grep computer image|left|300](https://imgs.search.brave.com/8aHH-RnyyXNR021COP4p01kvL0TVRLtRo8iPYREqVTM/rs:fit:860:0:0:0/g:ce/aHR0cHM6Ly93d3cu/Y29tbWFuZGlubGlu/ZS5jb20vd3AtY29u/dGVudC91cGxvYWRz/LzIwMjYvMDkvZ3Jl/cC1jb21tYW5kLWNo/ZWF0LXNoZWV0LTEy/MDB4NjAwLndlYnA)

The `grep` command is used to search for specific words, characters, or patterns inside files.
Syntax:
```bash
grep [options] "pattern" filename
```

**Common `grep` options**

> [!important]- Common `grep` options
> 
> | Option | Meaning                             | Example                     |
> | ------ | ----------------------------------- | --------------------------- |
> | `-i`   | Ignore uppercase/lowercase          | `grep -i "hello" file.txt`  |
> | `-n`   | Show line numbers                   | `grep -n "hello" file.txt`  |
> | `-v`   | Show lines that don't match         | `grep -v "hello" file.txt`  |
> | `-r`   | Search recursively in directories   | `grep -r "hello" folder/`   |
> | `-w`   | Match whole words only              | `grep -w "cat" file.txt`    |
> | `-o`   | Show only matching text             | `grep -o "hello" file.txt`  |
> | `-E`   | Enable extended regular expressions | grep -E "cat\|dog" file.txt |
> 

## grep -E (egrep)

`grep -E` searches text using **extended regular expressions** (ERE). It is useful when you need alternatives, optional parts, repetition, or grouping.

The basic form is:

```bash
grep -E 'pattern' filename
```

For example:

```bash
grep -E 'cat|dog' animals.txt
```

This prints lines containing either `cat` or `dog`.

> [!warning]
> Use **single quotes** around patterns. They prevent the shell from interpreting characters such as `*`, `$`, `?`, and `|`.

> [!info]- Patterns can used with `grep -E`
> 
> | Pattern         | Meaning                           | Example                                                                       |
> | --------------- | --------------------------------- | ----------------------------------------------------------------------------- |
> | `.`             | Any single character              | `c.t` matches `cat`, `cot`, `cut`                                             |
> | `^`             | Start of line                     | `^Error`. Meaning: Display only those lines that start with the word `Error`. |
> | `$`             | End of line                       | `failed$`. Meaning: Display only those lines that end with the word `failed`. |
> | `*`             | Zero or more of the previous item | `ab*` matches `a`, `ab`, `abb`                                                |
> | `+`             | One or more of the previous item  | `ab+` matches `ab`, `abb`, but not `a`                                        |
> | `?`             | Zero or one of the previous item  | `colou?r`                                                                     |
> | \|              | OR                                | cat\|dog. Meaning: Match either `cat` or `dog`.                               |
> | `(...)`         | Grouping                          | (cat\|dog)s. Meaning: Match either `cats` or `dogs`.                          |
> | `{m}`           | Exactly `m` repetitions           | `[0-9]{4}`                                                                    |
> | `{m,n}`         | Between `m` and `n` repetitions   | `[0-9]{2,4}`                                                                  |
> | `[...]`         | One character from a set          | `[aeiou]`                                                                     |
> | `[^...]`        | One character not in a set        | `[^0-9]`                                                                      |
> | `-` inside `[]` | Character range                   | `[a-z]`                                                                       |

# sort

![sort command|right|200](https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRQJz5tBNGhUzkPIeU8FZmsHwMfmcpoHGxNyz8a8ilNJjjgwEhWeGWvMuHn&s=10)

The `sort` command is used to <u>arrange lines of text in a file or command output in a particular order</u>. ==By default, it sorts text in ascending (alphabetical) order==.

Syntax:
```bash
sort [options] filename
```

## Common `sort` options

| Option | Meaning                                       | Example                       |
| ------ | --------------------------------------------- | ----------------------------- |
| `-r`   | Reverse order (descending)                    | `sort -r file.txt`            |
| `-n`   | Sort numerically (if a files contain numbers) | `sort -n numbers.txt`         |
| `-u`   | Remove duplicate lines                        | `sort -u file.txt`            |
| `-f`   | Ignore uppercase/lowercase differences        | `sort -f file.txt`            |
| `-k`   | Sort by a specific field/column               | `sort -k2 file.txt`           |
| `-t`   | Specify a field separator                     | `sort -t: -k3 file.txt`       |
| `-o`   | Save sorted output to a file                  | `sort -o output.txt file.txt` |

# uniq

![uniq image|right|200](https://imgs.search.brave.com/9P9oob63L_0aTmE3Hi2gSAC-xzf5N-aO108oUFcWqgo/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly9saW51/eGhhbmRib29rLmNv/bS9jb250ZW50L2lt/YWdlcy8yMDIwLzA2/L1VuaXFfQ29tbWFu/ZC5qcGc)

The `uniq` command is used to ==identify, remove, or count duplicate lines== in a text file. 
Syntax
```bash
uniq [options] filename
```

> [!important]
> `uniq` only detects consecutive (adjacent) duplicate lines. That's why it is often used with `sort`.

## Common `uniq` options

|Option|Meaning|Example|
|---|---|---|
|`-c`|Count occurrences of each line|`uniq -c names.txt`|
|`-d`|Display only duplicate lines|`uniq -d names.txt`|
|`-u`|Display only unique (non-repeated) lines|`uniq -u names.txt`|
|`-i`|Ignore uppercase/lowercase differences|`uniq -i names.txt`|
|`-D`|Display all repeated lines|`uniq -D names.txt`|
|`-f`|Ignore specified number of fields|`uniq -f 1 names.txt`|
|`-s`|Skip specified number of characters|`uniq -s 2 names.txt`|

# strings

The `strings` command is used to ==extract and display readable text== (printable character sequences) from files, especially binary files. ==It is useful when investigating executable files, binary files, and hidden text in files.==

Syntax:
```bash
strings filename
```

# base64

![base64 pic|left|200](https://imgs.search.brave.com/PZU5LxOYF8h2QFrDX4nzvdgRRYzFS5pOhHZ3CSNc_5A/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly93d3cu/a2V5Y2RuLmNvbS9p/bWcvc3VwcG9ydC9p/bWFnZS1iYXNlNjQt/ZW5jb2RpbmcucG5n)

The `base64` command is used to encode and decode data using ==Base64 encoding==. Base64 converts binary or text data into a sequence of characters that can be safely represented as text. 

Syntax:
```bash
base64 [options] [filename]
```


> [!important]
> Base64 is an encoding method, not encryption. It does not protect passwords or sensitive information.

## Encoding a file 
```bash
base64 file.txt
```

## Decoding a file
```bash
base64 -d encoded.txt
```

# tr (translate)

The Linux `tr` (translate) command is used to ==translate, replace, delete, or squeeze== characters from standard input. 

Syntax:
```bash
tr [OPTION] SET1 [SET2]
```

## Important `tr` options

| Option | Meaning                             | Example                               | Result     |
| ------ | ----------------------------------- | ------------------------------------- | ---------- |
| `-d`   | Delete characters                   | `echo "hello123world" \| tr -d '0-9'` | helloworld |
| `-s`   | Squeeze repeated characters         | `echo "heeellooo" \| tr -s 'el'`      | helooo     |
| `-c`   | Complement the character set        | `echo "abc123xyz456" \| tr -cd '0-9'` | 123456     |
| `-t`   | Truncate SET1 to the length of SET2 |                                       |            |

# xxd

The Linux `xxd` command is used to ==create a hexadecimal dump== of a file and convert ==hexadecimal data back into its original binary format==.

Syntax:
```bash
xxd [options] [input_file] [output_file]
```

## Creating Hexdump
### Display in the terminal
```bash
xxd file.txt
```
### Saving to a file
```bash
xxd file.txt > dump.txt
```

## Recovering Hexdump
```bash
xxd -r dump.txt restored.bin
```
`-r`: <u>Reverse hexadecimal dump</u>

# Compression and Decompression

![compressed|left|200](https://imgs.search.brave.com/KTOnJif7fDjDXvsWq-JkyFdouED9pqrEPwBTGJK2y7o/rs:fit:860:0:0:0/g:ce/aHR0cHM6Ly93d3cu/ZHVwbGljaGVja2Vy/LmNvbS9hc2V0cy9p/bWcvaW1hZ2VfY2F0/L2NvbXByZXNzLWpw/ZWctdG8tMjAwa2Iu/c3Zn)


| Task            | Command                       |
| --------------- | ----------------------------- |
| Create TAR      | `tar -cvf a.tar folder/`      |
| Extract TAR     | `tar -xvf a.tar`              |
| Create TAR.GZ   | `tar -czvf a.tar.gz folder/`  |
| Extract TAR.GZ  | `tar -xzvf a.tar.gz`          |
| Create TAR.BZ2  | `tar -cjvf a.tar.bz2 folder/` |
| Extract TAR.BZ2 | `tar -xjvf a.tar.bz2`         |
| Create ZIP      | `zip -r a.zip folder/`        |
| Extract ZIP     | `unzip a.zip`                 |
| Compress GZIP   | `gzip file.txt`               |
| Extract GZIP    | `gzip -d file.txt.gz`         |
| Compress BZIP2  | `bzip2 file.txt`              |
| Extract BZIP2   | `bzip2 -d file.txt.bz2`       |

# cp (copy)
The `cp` command is used to ==copy files and directories== from one location to another in Linux.
Syntax:
```bash
cp [options] source destination
```

# mv (move)
The `mv` command is used to ==move files and directories or rename== them in Linux.

Syntax:
```bash
mv [options] source destination
```
## Rename a file 
```bash
mv old.txt new.txt
```

# chmod (change mode)
`chmod` (**ch**ange **mod**e) changes the permission bits on a file or directory.

## Syntax

```
chmod [OPTION]... MODE[,MODE]... FILE...
```

## Two Ways to Specify Mode

### 1. Numeric (Octal)

[[Basic Commands#Linux permission numbers|File permission]] 

```
chmod 644 file.txt      # rw-r--r--
chmod 755 script.sh     # rwxr-xr-x
chmod 700 private/      # rwx------
```

### 2. Symbolic

Format: `[who][operator][perms]`

| Part         | Values                                            |
| ------------ | ------------------------------------------------- |
| **who**      | `u` (owner), `g` (group), `o` (others), `a` (all) |
| **operator** | `+` add, `-` remove, `=` set exactly              |
| **perms**    | `r`: read, `w`: write, `x`: execute               |

```
chmod u+x script.sh       # add execute for owner
chmod go-w file.txt       # remove write from group & others
chmod a=r file.txt        # set everyone to read-only
chmod g=u file.txt        # group gets same perms as owner
chmod o+t dir/            # add sticky bit to directory
```

## Relationship to `umask`

`umask` sets the _default_ permissions at file-creation time; `chmod` _changes_ permissions on existing files. A file created with `umask 022` gets `644`, and you can then adjust it further with `chmod`.

# nmap (scanning open services in network)

![nmap-pic|left|200](https://imgs.search.brave.com/HuuPwRLA5I9_E-mw-L5gofgcL43K5NpxAPYR6n-lc7o/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly93d3cu/dmFhZGF0YS5jb20v/d3AtY29udGVudC91/cGxvYWRzLzIwMjYv/MDMvTm1hcC5wbmc)

**Nmap** (Network Mapper) is an open-source network discovery and security auditing tool. It identifies hosts, open ports, running services, and operating systems on a network.
## Nmap Syntax

```
nmap [Scan Type(s)] [Options] {target specification}
```

## The network map

| Task                          | Description                                                                                                                                                                                                     | Example                      |
| ----------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------- |
| Network discovery             | Nmap identifies which devices are active on a network. <br>(Computers, Servers, Routers, Printers, Network devices)                                                                                             | `nmap -sn 192.168.1.0/24`    |
| Port scanning                 | It checks which ports are open, closed, or filtered.                                                                                                                                                            | `nmap -p 80,443 192.168.1.1` |
| Service and Version detection | Nmap can identify services running on open ports. It can help identify software versions running on a target system. ==This is useful for finding outdated software that might contain known vulnerabilities.== | `nmap -sV 192.168.1.1`       |
| Operating system detection    | Nmap can attempt to identify whether a device is running                                                                                                                                                        | `nmap -O 192.168.1.1`        |

Practise: [THM](https://tryhackme.com/room/nmap-aoc2026-qd4d569xun) 

# OpenSSL S_Client

![pic|right|200](https://external-content.duckduckgo.com/iu/?u=https%3A%2F%2Ftse1.mm.bing.net%2Fth%2Fid%2FOIP.pQ0mhKmvDcMZrZ-tdAEWBQHaEK%3Fr%3D0%26pid%3DApi&f=1&ipt=b737503f0cf4b0cb159485f74fb270dc9da94b15e834d940ed8f1c3b4ae8e012&ipo=images)

`openssl s_client` is a diagnostic command for connecting to a server using TLS and viewing details about the connection and certificate.

## Basic Syntax

```bash
openssl s_client [OPTIONS] 
```

## Options

| Option               | What it does                                                          | Example                    |
| -------------------- | --------------------------------------------------------------------- | -------------------------- |
| `-connect host:port` | Chooses the server and port to connect to.                            | `-connect example.com:443` |
| `-nocommands`        | Disables OpenSSL’s interactive commands while the connection is open. | `-nocommands`              |
| `-adv`               | For executing advanced commands                                       | `-adv`                     |

### -connect

```bash
openssl s_client -connect localhost:31790
```

Connects to localhost($127.0.0.1$) at port $31790$. 

### -nocommands

```bash
openssl s_client -connect localhost:31790 -nocommands
```

Now OpenSSL won't interpret the [[Basic Commands#Basic connected commands|special connected-command letters]]. Your input will be treated as application data instead.

### -adv

OpenSSL also supports advanced commands:

```bash
openssl s_client -connect localhost:31790 -adv
```

In advanced mode, commands use braces:

|Command|Purpose|
|---|---|
|`{help}`|Show available commands|
|`{quit}`|Close connection|
|`{reconnect}`|Reconnect|
|`{keyup}`|Update TLS keys|
|`{reneg}`|Attempt renegotiation|

See the official documentation: [OpenSSL s_client manual](https://docs.openssl.org/master/man1/openssl-s_client/?utm_source=chatgpt.com) .


## Basic connected commands

When you run `openssl s_client` interactively, OpenSSL recognizes certain letters at the beginning of a line.

|Command|Meaning|TLS version|
|---|---|---|
|`Q`|Close connection and exit|All|
|`R`|Attempt TLS renegotiation|TLS 1.2 and below|
|`C`|Reconnect using session resumption|Supported TLS versions|
|`k`|Send a TLS KeyUpdate message|TLS 1.3|
|`K`|Send KeyUpdate and request the server to update its keys too|TLS 1.3|

## Common OpenSSL status messages

|Message|Meaning|
|---|---|
|`read R BLOCK`|OpenSSL needs to wait for incoming data.|
|`read W BLOCK`|OpenSSL needs the connection to become writable before continuing.|
|`read A BLOCK`|OpenSSL is waiting for an asynchronous operation.|
|`read X BLOCK`|OpenSSL is waiting for an X.509 certificate lookup.|
|`CONNECTED`|TCP connection established.|
|`DONE`|OpenSSL client has finished and is exiting.|
|`RENEGOTIATING`|TLS renegotiation is being attempted (TLS 1.2 or earlier).|
|`KEYUPDATE`|TLS 1.3 traffic keys are being updated.|
|`closed`|TLS connection was closed cleanly by the peer.|
|`CONNECTION CLOSED BY SERVER`|The server closed the connection.|
|`no peer certificate available`|No server certificate was received.|
|`No ALPN negotiated`|No application protocol was negotiated using ALPN.|

The `read R BLOCK`, `read W BLOCK`, and similar messages are internal I/O status indicators, not application errors.

|Command|OpenSSL action|Explanation|
|---|---|---|
|`Q`|`DONE`|Closes the TLS connection and exits OpenSSL.|
|`R`|`RENEGOTIATING`|Attempts TLS renegotiation (TLS 1.2 and earlier).|
|`k`|`KEYUPDATE`|Updates TLS 1.3 traffic keys without requesting a reciprocal update.|
|`K`|`KEYUPDATE`|Updates TLS 1.3 traffic keys and requests the server to update its keys too.|

Remember:
- `Q` = Quit
- `R` = Renegotiate
- `k` = Key update
- `K` = Key update + request peer update

These are OpenSSL connected commands, not ordinary messages sent to the application server.

# diff

![pic|left|200](https://external-content.duckduckgo.com/iu/?u=https%3A%2F%2Ftse1.mm.bing.net%2Fth%2Fid%2FOIP.E77YaM4b9goj32xtiQG-7AHaEK%3Fpid%3DApi&f=1&ipt=1fa974343f16a4a5cbd6e662eaa52493ee2bd928eec45096ffc06d1bef5869cb&ipo=images)

`diff` compares two files (or directories) **line by line** and prints the differences. No output means the files are identical (exit code 0); exit code 1 means differences found; 2 means an error.

```
diff [options] file1 file2
```

## Common options

| Option | Description                                       |
| ------ | ------------------------------------------------- |
| `-u`   | Unified format (most common, used by Git/patches) |
| `-c`   | Context format (3 lines of surrounding context)   |
| `-y`   | Side-by-side, two-column output                   |
| `-r`   | Recursively compare directories                   |
| `-q`   | Report only **whether** files differ              |
| `-i`   | Ignore case differences                           |
| `-w`   | Ignore all whitespace                             |
| `-b`   | Ignore changes in amount of whitespace            |
| `-N`   | Treat absent files as empty                       |

# Cron and CronTab

`cron` runs commands automatically on a schedule. `crontab` is the command you use to view or edit scheduled jobs.

## Common commands

```bash
crontab -e      # edit your scheduled jobs
crontab -l      # list your jobs
crontab -r      # remove all your jobs — use carefully
```

A user crontab entry has five time fields followed by the command:

```text
minute hour day-of-month month day-of-week command
```

```text
* * * * * command-to-be-executed
- - - - -
| | | | +------ Day of the week (0–7) (Sunday is 0 or 7)
| | | +-------- Month (1–12)
| | +---------- Day of the month (1–31)
| +------------ Hour (0–23)
+-------------- Minute (0–59)
```

For example:

```cron
30 2 * * 1-5 /home/sam/bin/backup.sh
```

This runs the script at **2:30 a.m., Monday through Friday**. The fields support values, lists, ranges, and steps; `*` means “every.” <citation src="1"></citation> 

> If you don't know either the pattern made by you what it actually mean or create a pattern without deep knowledge. 
> Look: https://crontab.guru/ 

More examples:

```cron
0 * * * * /home/sam/bin/hourly-task.sh   # every hour, on the hour
0 9 * * 1    /home/sam/bin/monday.sh     # Mondays at 9:00 a.m.
*/15 * * * * /home/sam/bin/check.sh      # every 15 minutes
```

To add one, run `crontab -e`, enter a line, save, and exit. Jobs run as the owner of that crontab. 

> [!important]
> Use full paths where possible, since cron may have a more limited environment than your interactive shell. Redirect output to a log if you want to inspect it later, for example:
> 
> ```cron
> 30 2 * * 1-5 /home/sam/bin/backup.sh >> /home/sam/backup.log 2>&1
> ```
> 

> [!info]
> For system-wide cron files such as `/etc/crontab` and `/etc/cron.d/`, entries also include a username field. These differ from personal crontabs. <citation src="1,5"></citation>

> Video Understanding: [YouTube](https://www.youtube.com/watch?v=Ync6SdB51Z4) 

# which (command -v)

`which` prints the path of a command found in your `PATH`:

```bash
which node
which python3
```

For a shell built-in that does the same basic lookup:

```bash
command -v node
```

To resolve symlinks and get the actual executable path:

```bash
readlink -f "$(command -v node)"
```






