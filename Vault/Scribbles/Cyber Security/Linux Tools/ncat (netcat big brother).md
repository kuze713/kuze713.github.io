![700](https://imgs.search.brave.com/8TD1ReVDLd7zhSUOHr7Fg4pgoqALajTe2IiQ0NqJRzc/rs:fit:0:180:1:0/g:ce/aHR0cHM6Ly9pLnBp/bmltZy5jb20vb3Jp/Z2luYWxzL2UzLzQy/Lzk3L2UzNDI5NzNl/YWRhMzBjYTI3ZmVh/Yzk3ZTVmZmI1MWU3/LmpwZw)

**`ncat`** is a network utility from the Nmap project that concatenates and redirects sockets — essentially a ==more feature-rich successor to the classic== `netcat` (`nc`). It supports TCP, UDP, SCTP, Unix sockets, and TLS encryption.

**Basic syntax:**

```
ncat [OPTIONS] [hostname] [port]
```

**Common operations:**

| Task                         | Command                             |
| ---------------------------- | ----------------------------------- |
| Connect to a host            | `ncat example.org 8080`             |
| Listen on a port             | `ncat -l 8080`                      |
| Persistent listener          | `ncat -lk 8080`                     |
| Port scan (zero-I/O)         | `ncat -zv host 80`                  |
| UDP connection               | `ncat -u host 53`                   |
| Execute a command on connect | `ncat -e /bin/bash -l 4444 -k`      |
| TLS-encrypted listener       | `ncat --ssl -l 9443`                |
| File transfer (receive)      | `ncat -l 9000 > received.tar`       |
| File transfer (send)         | `cat archive.tar \| ncat host 9000` |

**Key flags:**

| Flag                 | Description                                     |
| -------------------- | ----------------------------------------------- |
| `-l` / `--listen`    | Listen for incoming connections                 |
| `-k` / `--keep-open` | Accept multiple connections (persistent server) |
| `-u` / `--udp`       | Use UDP instead of TCP                          |
| `-z`                 | Zero-I/O scan mode (report status only)         |
| `-v` / `-vv`         | Verbose output                                  |
| `-n` / `--nodns`     | Skip DNS resolution                             |
| `-e CMD`             | Execute a command after connecting              |
| `-c CMD`             | Execute command via `/bin/sh`                   |
| `--ssl`              | Enable TLS encryption                           |
| `-w N`               | Connect timeout (seconds)                       |
| `-m N`               | Max simultaneous connections (default 100)      |
| `-4` / `-6`          | Force IPv4 / IPv6 only                          |

# Chatting using ncat
## Two-user chat

**Listener** (start first):

```
ncat -l <port>
```

**Client**:

```
ncat <listener-host> <port>
```

Both sides can now type freely — whatever one types appears on the other's screen. Press **Ctrl+D** to end the session.

## Multi-user chat (with usernames)

`--chat` enables connection brokering automatically and prefixes each message with a unique ID (e.g. `<user0>`, `<user1>`) so you can tell who said what:

**Server**:

```
ncat -l --chat <port>
```

**Clients** (any number):

```
ncat <server-host> <port>
```

The server itself does **not** see the chat traffic — it only relays between clients. Add `-v` to at least see connections being made.

## With SSL encryption

```
# Server
ncat -l --chat --ssl <port>
# Client
ncat --ssl <server-host> <port>
```

## Key notes

- **No encryption by default** — add `--ssl` for sensitive conversations.
- **Line-buffered** — you must press **Enter** to send a line.
- The listener must be started **before** clients connect.
- Without `--broker`/`--chat`, each client gets its own private channel with the listener; clients cannot hear each other.

Source: [Ncat Users' Guide – Chatting](https://nmap.org/ncat/guide/ncat-chat.html)

# File transfer
## Single file

**Receiver** (start first):

```
ncat -l <port> > outputfile
```

**Sender**:

```
ncat --send-only <receiver-host> <port> < inputfile
```

Alternatively, the **sender can listen** (useful when the receiver is behind NAT):

```
# Sender
ncat -l --send-only <port> < inputfile
# Receiver
ncat <sender-host> <port> > outputfile
```

`--send-only` closes the connection after the transfer completes so you don't have to press Ctrl+C.

## Multiple files / directory (pipe through tar)

```
# Receiver
ncat -l <port> | tar xzvf -
# Sender
tar czvf - <files> | ncat --send-only <receiver-host> <port>
```

## Key notes

- **No encryption** — data is sent in plaintext. Use only on trusted networks, or wrap in `openssl` / use `scp`/`rsync` for sensitive data.