![](https://imgs.search.brave.com/T0HII3bpFGfq6PI3Bkz4miQvLTlatcZBQrt_5s16XVs/rs:fit:0:180:1:0/g:ce/aHR0cHM6Ly93d3cu/bm90aW9uLmNvbS9f/bmV4dC9pbWFnZT91/cmw9aHR0cHM6Ly9z/My11cy13ZXN0LTIu/YW1hem9uYXdzLmNv/bS9wdWJsaWMubm90/aW9uLXN0YXRpYy5j/b20vNjIyNzUxYmIt/YTEzNy00ZmVjLWIz/ZDAtMjJiYmY0N2Mx/NGVlLzcwZDZhMTFh/LTQwYzAtNDA3Zi04/NDllLTk3YThiNjFk/MmVkYnBuZy5wbmcm/dz0zODQwJnE9NzU)

**Netcat** (abbreviated **`nc`**) is a ==networking utility for reading from and writing to TCP/UDP connections==. It's often called the =="Swiss Army knife"== of networking.

**Syntax**:

```
nc [options] host port
```

**Common** Options

| Flag        | Description                     |
| ----------- | ------------------------------- |
| `-l`        | Listen for incoming connections |
| `-p <port>` | Specify source port             |
| `-u`        | Use UDP instead of TCP          |
| `-v`        | Verbose output                  |
| `-z`        | Zero-I/O mode (port scanning)   |
| `-n`        | Numeric-only, skip DNS          |
| `-w <secs>` | Connection timeout              |
| `-k`        | Keep listening after disconnect |
| `-4` / `-6` | Force IPv4 / IPv6               |

**Key Use Cases** 

| Task                    | Command                   |
| ----------------------- | ------------------------- |
| Check if a port is open | `nc -zv host 80`          |
| Scan a port range       | `nc -zv host 20-80`       |
| Listen on a port        | `nc -l 5555`              |
| Keep listening          | `nc -lk 5555`             |
| Connect to a host       | `nc host 5555`            |
| Send a file             | `nc host 5555 < file.txt` |
| Receive a file          | `nc -l 5555 > file.txt`   |
| UDP connection          | `nc -u host 53`           |
| Set timeout             | `nc -w 5 host 80`         |

# Use netcat to chat

## Basic Process

**Port forwarding** — On the listener's router, forward the chosen port (e.g., 5555) to the listener's internal IP. The connecting side then uses the listener's **public IP**:

```bash
# Listener (behind NAT, port forwarded on router)
nc -l -p 5555
# Client (different network)
nc <public_ip_of_listener> 5555
```

Then start typing in any terminal, the text will apear in both terminal. 

## Example

Taking my first pc. 
```bash
localhost:~# ip a
1: lo: <LOOPBACK,UP,LOWER_UP> mtu 65536 qdisc noqueue state UNKNOWN qlen 1000
    link/loopback 00:00:00:00:00:00 brd 00:00:00:00:00:00
    inet 127.0.0.1/8 scope host lo
       valid_lft forever preferred_lft forever
2: eth0: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc pfifo_fast state UP ql
en 1000
    link/ether 02:59:92:2c:69:8c brd ff:ff:ff:ff:ff:ff
    inet 10.5.188.164/16 brd 10.5.255.255 scope global dynamic noprefixroute eth
0
       valid_lft 881sec preferred_lft 768sec
```
It's public ip is: ==10.5.188.164==

And this is my second pc.
```bash
localhost:~# ip a
1: lo: <LOOPBACK,UP,LOWER_UP> mtu 65536 qdisc noqueue state UNKNOWN qlen 1000
    link/loopback 00:00:00:00:00:00 brd 00:00:00:00:00:00
    inet 127.0.0.1/8 scope host lo
       valid_lft forever preferred_lft forever
2: eth0: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc pfifo_fast state UP ql
en 1000
    link/ether 02:bb:2d:6f:5d:e3 brd ff:ff:ff:ff:ff:ff
    inet 10.5.33.221/16 brd 10.5.255.255 scope global dynamic noprefixroute eth0
       valid_lft 722sec preferred_lft 609sec
```
and it's public ip is: ==10.5.33.221==.

Making my first computer listener. 
```bash
localhost:~# nc -l -p 5555
```

and connecting the second pc in the tunnel.
```bash
localhost:~# nc 10.5.188.164 5555
```

> [!attention]
> I have used the first pc public ip on second pc, as my first pc is the listerner and making the tunnel.

Now type anything in one terminal and hit `enter` that will found in both terminal.

> [!abstract]- pc one
> ```bash
> localhost:~# ip a
> 1: lo: <LOOPBACK,UP,LOWER_UP> mtu 65536 qdisc noqueue state UNKNOWN qlen 1000
>     link/loopback 00:00:00:00:00:00 brd 00:00:00:00:00:00
>     inet 127.0.0.1/8 scope host lo
>        valid_lft forever preferred_lft forever
> 2: eth0: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc pfifo_fast state UP ql
> en 1000
>     link/ether 02:59:92:2c:69:8c brd ff:ff:ff:ff:ff:ff
>     inet 10.5.188.164/16 brd 10.5.255.255 scope global dynamic noprefixroute eth
> 0
>        valid_lft 881sec preferred_lft 768sec
> 
> localhost:~# nc -l -p 5555
> hello from second pc
> ```

> [!abstract]- pc two
> ```bash
> localhost:~# ip a
> 1: lo: <LOOPBACK,UP,LOWER_UP> mtu 65536 qdisc noqueue state UNKNOWN qlen 1000
>     link/loopback 00:00:00:00:00:00 brd 00:00:00:00:00:00
>     inet 127.0.0.1/8 scope host lo
>        valid_lft forever preferred_lft forever
> 2: eth0: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc pfifo_fast state UP ql
> en 1000
>     link/ether 02:bb:2d:6f:5d:e3 brd ff:ff:ff:ff:ff:ff
>     inet 10.5.33.221/16 brd 10.5.255.255 scope global dynamic noprefixroute eth0
>        valid_lft 722sec preferred_lft 609sec
> 
> localhost:~# nc 10.5.188.164 5555
> hello from second pc
> ```

Press `ctrl + c` to close netcat. 

> [!warning] 
> `nc` cannot let us communicate more than two computer. For communicating more than two use `ncat`. 
> [[ncat (netcat big brother)#Chatting using ncat| Chatting over ncat]] 

## Resources

- Youtube Tutorial: [chatting over netcat](https://www.youtube.com/watch?v=WuWsawNl0C4&list=PLW5y1tjAOzI1v-RQ8rAftvqKawXQR87eL&index=2) 
- **Tools**: Using ==online linux terminal==: https://bellard.org/jslinux/ 

# File transfer

## Process

## Basic File Transfer

**Receiver** (listens for incoming data and saves to a file):

```
nc -l -p 1234 > received_file
```

**Sender** (connects to the receiver and pipes the file in):

```
nc -w 3 receiver_ip 1234 < file_to_send
```

## Example

```bash
localhost:~# ip a
2: eth0: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc pfifo_fast state UP ql
en 1000
    link/ether 02:33:70:f3:aa:4c brd ff:ff:ff:ff:ff:ff
    inet 10.5.197.73/16 brd 10.5.255.255 scope global dynamic noprefixroute eth0
       valid_lft 754sec preferred_lft 604sec

localhost:~# ls -la
total 28
drwxr-xr-x    2 root     root           167 Mar 18  2026 .
drwxrwxrwx   21 root     root           461 Nov 12 08:44 ..
```

First pc with ip: <u>10.5.197.73</u> has no file. 

```bash
localhost:~# ip a
2: eth0: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 1500 qdisc pfifo_fast state UP ql
en 1000
    link/ether 02:72:8e:60:57:f2 brd ff:ff:ff:ff:ff:ff
    inet 10.5.108.124/16 brd 10.5.255.255 scope global dynamic noprefixroute eth
0
       valid_lft 462sec preferred_lft 349sec

localhost:~# ls -la
total 32
drwxr-xr-x    2 root     root           197 Mar 18  2026 .
drwxrwxrwx   21 root     root           461 Nov 12 08:43 ..
-rw-r--r--    1 root     root            58 Nov 12 08:21 text-file.txt
```

Second pc with ip <u>10.5.108.124</u> has a `text-file.txt`. 
Sending this file to first pc.

Our first pc is receiving the file, so it be the lisner and second pc sending so be the sender.
First pc:
```bash
localhost:~# nc -l -v -p 31337 > recived-file
listening on 0.0.0.0:31337 ...
```
Second pc:
```bash
localhost:~# nc 10.5.197.73 31337 -v -w 3 < text-file.txt
10.5.197.73 (10.5.197.73:31337) open
```

Seeing the message on second pc `10.5.197.73 (10.5.197.73:31337) open` that connection successful after some second the nc will automatically cut out meaning file transfer successfull. 

Now on first pc we have the file.
```bash
-rw-r--r--    1 root     root            58 Nov 12 08:48 recived-file
```

> [!info]
> Here `-v` use to see ==verbose== outputs.

# Port Scanning with `nc`

The core flag is **`-z`** (zero-I/O mode) — it attempts a TCP connection and immediately closes without sending data. Combine with **`-v`** for output.

| Scenario | Command |
|---|---|
| Single port | `nc -zv 192.168.1.100 22` |
| Port range | `nc -zv 192.168.1.100 20-100` |
| Specific ports | `nc -zv 192.168.1.100 21 22 25 80 443` |
| Fast scan | `nc -zv -n -w 1 192.168.1.100 1-1024` |
| UDP scan | `nc -zv -u -w 1 192.168.1.100 53` |
| Open ports only | `nc -zv 192.168.1.100 1-1024 2>&1 \| grep succeeded` |

| Flag | Purpose |
|---|---|
| `-z` | Zero-I/O scan (connect + close, no data) |
| `-v` | Verbose output |
| `-n` | Skip DNS resolution (faster) |
| `-w 1` | 1-second timeout per port |
| `-u` | UDP mode |

## Result interpretation

| Output             | Meaning                    |
| ------------------ | -------------------------- |
| `succeeded!`       | Open                       |
| Connection refused | Closed                     |
| Timeout            | Likely filtered (firewall) |

## Limitations vs. nmap

| Limitation                  | Impact                                |
| --------------------------- | ------------------------------------- |
| Sequential only             | Full-range scans are slow             |
| No version detection        | Open/closed/filtered only             |
| Full TCP handshake (no SYN) | Easier to detect by IDS               |
| UDP unreliable              | No response ≠ closed; may be filtered |

**Rule of thumb:** `nc` for a quick "is this port open?" check; **nmap** for anything beyond that.

# Executing shell/program

```bash
nc -l -p 4444 -e python3 script.py # listener
```

```bash
nc <host> 4444 # executer
```


