
![pic|center](https://duckduckgo.com/i/b34d8a011d7ad9f6.png)

Bash scripts are files containing commands that you run in the terminal. They automate tasks and make your work more efficient.

# 1. Creating a Bash Script

A Bash script is simply a file containing commands that Bash executes from top to bottom.

## The anatomy of a script

```bash
#!/bin/bash

# This is a comment
echo "Hello, World!"
```

|Part|Purpose|
|---|---|
|`#!/bin/bash`|Shebang: tells the system to use Bash|
|`#`|Creates a comment|
|`echo`|Prints output|
|`./script.sh`|Executes the script|

> [!tip] Remember: Shebang = Interpreter The first line tells the operating system which interpreter should run the script.

## Create and execute

```bash
# Create a script
nano script.sh

# Give execute permission
chmod +x script.sh

# Execute the script
./script.sh
```

Alternatively:

bash

```
bash script.sh
```

**Important:** Running `bash script.sh` does not require execute permission.

# 2. Variables

A variable is a named container that stores information.

## Creating and accessing variables

```bash
name="John Doe"
age=25

# Access values using $
echo "$name"
echo "$age"
```

![variable-pic|right|250](https://external-content.duckduckgo.com/iu/?u=https%3A%2F%2Ftse4.mm.bing.net%2Fth%2Fid%2FOIP.cb5QKGqtSTZQ0-B1WXOawwAAAA%3Fr%3D0%26pid%3DApi&f=1&ipt=7dd94ad22843826030a3a37f238093f4a37972a30e6bcb06bdc068c75790f6bd&ipo=images)

> [!warning] Golden Rule Never put spaces around `=`.
> 
> ```bash
> name="John"    # Correct
> name = "John"  # WRONG
> ```

### Variable naming and usage

|Syntax|Meaning|
|---|---|
|`name="John"`|Assign a value|
|`$name`|Access a variable|
|`${name}`|Explicit variable expansion|
|`unset name`|Delete a variable|
|`readonly name`|Make a variable read-only|

### Why use `{}`?

Braces clearly separate a variable name from surrounding text.

bash

```
name="John"

echo "${name}Doe"
# JohnDoe
```

Without braces, Bash interprets `$nameDoe` as a different variable.

## Environment variables

Environment variables provide information to the shell and child processes.

```bash
echo "$PATH"
echo "$HOME"
echo "$USER"
```

To create an environment variable:

```bash
export MY_NAME="John"
```

> [!info] Remember
> 
> - Normal variable: available in the current shell or script.
> - Exported variable: also available to child processes.

## Local vs Global variables

![pic-variable|left|200](https://external-content.duckduckgo.com/iu/?u=https%3A%2F%2Ftse1.mm.bing.net%2Fth%2Fid%2FOIP.ub39R8OSROubp6JAVUHT9QHaDD%3Fr%3D0%26pid%3DApi&f=1&ipt=67cea4d1f85146d63a0ffe59a77c4aaf2d89354877a76c1fc75e708326b7e0c1&ipo=images)

**Global variable:** Accessible throughout the script, subject to shell scope rules.
**Local variable:** Available only inside the function where it is declared.

```bash
name="Global"

my_function() {
    local name="Local"
    echo "$name"
}

my_function
echo "$name"
```

> [!warning]
> without `local`, a variable assigned inside a Bash function is generally global (more precisely, it belongs to the current shell), so it can be used after the function returns.

Output:

```text
Local
Global
```

> [!tip] Memory trick `local` = Limited to the function.

# 3. Data Types

![pic-datatype](https://external-content.duckduckgo.com/iu/?u=https%3A%2F%2Ftse2.mm.bing.net%2Fth%2Fid%2FOIP.4900RXlS0UBfReAvJDNiEwHaEK%3Fr%3D0%26pid%3DApi&f=1&ipt=38f6a3fdc1a32de0186debe4df92b16c8231ea88a9fa7f20ba616c6df61e96cd&ipo=images)

Bash is primarily a string-oriented shell. It does not have strict variable types like C, Java, or Python. For practical scripting, remember these common data structures:

- Strings
- Integers (for arithmetic)
- Arrays
- Associative arrays (dictionaries)


| Data Type          | Creating                                           | Accessing            | Details                                                           |
| ------------------ | -------------------------------------------------- | -------------------- | ----------------------------------------------------------------- |
| String             | `name="kuze713"`                                   | `$name` or `${name}` | [[Bash and Scripting#3.1 Strings Operations\|more]]               |
| Integers           | `num=5`                                            | `$num` or `${num}`   |                                                                   |
| Arrays             | `arr=("app" "bash" "copy")`                        | `${arr[0]}`          | [[Bash and Scripting#4. Arrays\|more]]                            |
| Associative Arrays | `declare -A arr=([a]="app" [b]="bash" [c]="copy")` | `${arr[a]}`          | [[Bash and Scripting#4.1 Associative arrays (Dictionary)\|more]]  |

## 3.1 Strings Operations

```bash
variable_name="something"       # creating variable

# accessing value
echo $variable_name
echo ${variable_name}

# operations
echo ${#variable_name}          # length of string
echo ${variable/old/new}        # replacing the first match to new string
echo ${variable//old/new}       # replacing the all   match to new string

# sub-strings
echo ${variable:start:end}      # creating substring from index(start) to index(end)
```

### Exmaple

```bash
#!/usr/bin/env bash
variable_name="hello world"

# Accessing the value
echo "$variable_name"       # hello world
echo "${variable_name}"     # hello world

# String length
echo "${#variable_name}"    # 11

# Replace the first match
echo "${variable_name/o/a}"    # hella world

# Replace all matches
echo "${variable_name//l/x}"   # hexxo worxd

# Substring: start at index 0, take 5 characters
echo "${variable_name:0:5}"    # hello
```

## 3.2 Numbers

Bash supports integer arithmetic natively.

> [!tip]
> Use `$(( ))` to perform calculations.

```bash
num1=10
num2=5

sum=$((num1 + num2))
difference=$((num1 - num2))
product=$((num1 * num2))
quotient=$((num1 / num2))
remainder=$((num1 % num2))
power=$((num1 ** 2))

echo "Sum: $sum"
echo "Difference: $difference"
echo "Product: $product"
echo "Quotient: $quotient"
echo "Remainder: $remainder"
echo "Power: $power"
```

|Operator|Meaning|Example|
|---|---|---|
|`+`|Addition|`5 + 2 = 7`|
|`-`|Subtraction|`5 - 2 = 3`|
|`*`|Multiplication|`5 * 2 = 10`|
|`/`|Division|`5 / 2 = 2`|
|`%`|Remainder|`5 % 2 = 1`|
|`**`|Exponentiation|`2 ** 3 = 8`|

> [!warning] Important Bash integer division discards the fractional part.
> 
> `5 / 2` gives `2`, not `2.5`.
> 
> For floating-point calculations, use tools such as `bc` or `awk`.

# 4. Arrays

An array stores multiple values inside a single variable. Think of an array as a row of boxes, where each box has an index.

![pic-array](https://external-content.duckduckgo.com/iu/?u=https%3A%2F%2Ftse3.mm.bing.net%2Fth%2Fid%2FOIP.GRQu6HKmBgXCg_maWUFwZQHaEK%3Fr%3D0%26pid%3DApi&f=1&ipt=9c78e5db88882b9770afe4fee1166e9b214c434a26a49b36a007752c2244cd35&ipo=images)

```bash
#!/usr/bin/bash

arr=("app" "bash" "copy") # creating array

# accessing
echo ${arr[0]} # accessing first element
echo ${arr[@]} # accessing all elements

# operation
echo ${#arr[@]} # length of array
arr[1]="break" # update element
arr+=("deamon") # append element

echo ${arr[@]} # app break copy deamon
```

> [!important] Indexing starts at ZERO

## 4.1 Associative arrays (Dictionary)

![pic-dict|left|200](https://external-content.duckduckgo.com/iu/?u=https%3A%2F%2Fimages.cartoonstock.com%2Flowres%2Fmiscellaneous-dictionary-joke_book-humor_book-anthropomorphic-literary-CS620708_low.jpg&f=1&nofb=1&ipt=fad4687d5b9ee92f405ea81ac5daf1d36cf6aff9d672d14436082040dc23e089&ipo=images)

An associative array stores values using named keys instead of numerical indexes.

Think of it as a dictionary:
`key → value`

```bash
#!/bin/bash

# creating dictionary
declare -A dic=(
        [a]="app"
        [b]="break"
        [c]="continue"
)

# accessing
echo ${dic[a]}            # accessing value via key
echo ${dic[@]}            # accessing all values
echo ${!dic[@]}           # accessing all keys

# operations
dic[b]="bin"              # update element
dic[d]="deamon"           # append element
echo ${#dic[@]}           # number of elements in dictionary
unset dic[c]              # delete element
echo ${!dic[@]}
unset dic                 # delete dictionary
```

> [!warning] Bash version Associative arrays require Bash 4 or later.

## 4.2 Empty arrays

```bash
# Empty indexed array
fruits=()

# Empty associative array
declare -A colors=()
```

Add elements later:

```bash
fruits+=("apple")
colors[apple]="red"
```

# 5. Operators

Operators allow Bash to calculate values, compare information, and control execution. Remember these five categories:

1. Comparison
2. String
3. Arithmetic
4. Logical
5. File tests

![pic-operator](https://external-content.duckduckgo.com/iu/?u=https%3A%2F%2Ftse2.mm.bing.net%2Fth%2Fid%2FOIP.xO-VEWKbcVikdhNqFcND1QHaEC%3Fr%3D0%26pid%3DApi&f=1&ipt=fc1539c796a3ed287fb3a1650fbfbdc04fe1b3e41eb4862568557df633877fe9&ipo=images)

## 5.1 Comparison operators (Numbers)

Used to compare integer values inside `[[ ]]` or `[ ]`.

| Operator | Meaning          | Example         | Using  `(( ... ))` |
| -------- | ---------------- | --------------- | ------------------ |
| `-eq`    | Equal            | `[[ 5 -eq 5 ]]` | `(( 5 == 5 ))`     |
| `-ne`    | Not equal        | `[[ 5 -ne 3 ]]` | `(( 5 != 3 ))`     |
| `-lt`    | Less than        | `[[ 3 -lt 5 ]]` | `(( 3 < 5 ))`      |
| `-le`    | Less or equal    | `[[ 5 -le 5 ]]` | `(( 5 <= 5 ))`     |
| `-gt`    | Greater than     | `[[ 8 -gt 5 ]]` | `(( 8 > 5 ))`      |
| `-ge`    | Greater or equal | `[[ 5 -ge 5 ]]` | `(( 5 >= 5 ))`     |

Example:

```bash
age=20

if [[ "$age" -ge 18 ]]; then
    echo "Adult"
fi
```

```bash
#!/bin/bash
num=5
if (( num == 5 )); then
        echo "number equal to five"
else
        echo "number not equal to five"
fi
```

> [!tip] Memory trick
> 
> - `eq` = Equal
> - `ne` = Not Equal
> - `lt` = Less Than
> - `gt` = Greater Than
> - `le` = Less or Equal
> - `ge` = Greater or Equal

## 5.2 String comparison operators

Used to compare text.

|Operator|Meaning|
|---|---|
|`==` or `=`|Equal|
|`!=`|Not equal|
|`<`|Alphabetically before|
|`>`|Alphabetically after|
|`-z`|String is empty|
|`-n`|String is not empty|

Example:

```bash
name="Alice"

if [[ "$name" == "Alice" ]]; then
    echo "Welcome Alice"
fi
```

Check whether a string is empty:

```bash
if [[ -z "$name" ]]; then
    echo "Name is empty"
fi
```

> [!info] Important Inside `[[ ]]`, `<` and `>` perform lexicographical comparisons.
> 
> Inside `(( ))`, they perform numerical comparisons.

## 5.3 Arithmetic operators

Used inside `$(( ))` or `(( ))`.

```bash
echo $((10 + 5))
echo $((10 - 5))
echo $((10 * 5))
echo $((10 / 5))
echo $((10 % 3))
echo $((2 ** 3))
```

## 5.4 Logical operators

Used to combine or reverse conditions.

| Operator | Meaning | Memory trick          |
| -------- | ------- | --------------------- |
| `&&`     | AND     | Both must be true     |
| \|       | OR      | One must be true      |
| `!`      | NOT     | Reverse the condition |

Example:

```bash
age=25
has_id=true

if [[ "$age" -ge 18 && "$has_id" == "true" ]]; then
    echo "Access granted"
fi
```

## 5.5 File test operators

Used to check files and directories.

|Operator|Meaning|
|---|---|
|`-e`|Path exists|
|`-f`|Regular file exists|
|`-d`|Directory exists|
|`-s`|File exists and is not empty|
|`-r`|File is readable|
|`-w`|File is writable|
|`-x`|File is executable|

Example:

```bash
file="config.yaml"

if [[ -f "$file" ]]; then
    echo "File exists"
else
    echo "File not found"
fi
```

> [!tip] Remember File tests begin with `-`.
> 
> `-f` = File, `-d` = Directory, `-r` = Readable.

# 6. Conditional Statements

![pic-if-else|right|240](https://external-content.duckduckgo.com/iu/?u=https%3A%2F%2Ftse2.mm.bing.net%2Fth%2Fid%2FOIP.JY2gReL4-S_5s76jvkewVQHaE8%3Fr%3D0%26pid%3DApi&f=1&ipt=dc90bda17bbfe22fdd16328471902df1ab8687a2b51d3c12d0d1ebddf5b10ab5&ipo=images)

Conditionals allow a script to make decisions.

Think of them as a traffic signal:

- If condition is true → Execute one path.
- Otherwise → Execute another path.

```bash
#!/bin/bash

num=$1
if (( num >= 0 && num <= 100 )); then
        if (( num >= 80 )); then
                echo "You got A"
        elif (( num >= 50 )); then
                echo "You got B"
        elif (( num >= 33 )); then
                echo "You got C"
        else
                echo "You got F"
        fi
else
        echo "ERROR: INVALID NUMBER"
        echo "Try again"
fi
```

```bash
localhost@kali:~$ bash script.sh 102
ERROR: INVALID NUMBER
Try again
```

**When should you use nested if?**
When a second condition should only be checked after the first condition succeeds.

> [!tip] Keep nesting readable If your conditions become too complicated, consider using `&&`, `||`, or separate functions.

## 6.1 Common conditional patterns

```bash
# Check whether a file exists
if [[ -e "$path" ]]; then
    echo "Exists"
fi

# Check whether a directory exists
if [[ -d "$directory" ]]; then
    echo "Directory found"
fi

# Check whether a variable is empty
if [[ -z "$name" ]]; then
    echo "Empty"
fi

# Check whether two strings match
if [[ "$a" == "$b" ]]; then
    echo "Match"
fi

# Numerical comparison
if (( number > 10 )); then
    echo "Greater than 10"
fi
```

# 7. Loops

![pic-loops](https://external-content.duckduckgo.com/iu/?u=https%3A%2F%2Ftse2.mm.bing.net%2Fth%2Fid%2FOIP.Mr_Ygl3-nl1nxC1Qs8pEmwHaEK%3Fr%3D0%26pid%3DApi&f=1&ipt=20476253c788709629685968a6be35daae318e115d11c12ca895d5956788857a&ipo=images)

Loops repeat a block of commands. Think of loops as an instruction: **Keep doing something until you have finished.**

Bash has three primary loops:

|Loop|Meaning|Memory trick|
|---|---|---|
|`for`|Iterate over items or a range|For each|
|`while`|Repeat while condition is true|While true|
|`until`|Repeat until condition becomes true|Until true|

## 7.1 For loop

A `for` loop repeats commands for each item in a list.

### Basic syntax

```bash
for variable in list; do
    commands
done
```

Example:

```bash
for fruit in apple banana cherry; do
    echo "$fruit"
done
```

Output:

```text
apple
banana
cherry
```

### C-style for loop

Useful when counting with a counter.

```bash
for ((i = 0; i < 5; i++)); do
    echo "$i"
done
```

Output:

```text
0
1
2
3
4
```

### Understand the three parts

```bash
for ((initialization; condition; update))
```

|Part|Purpose|Example|
|---|---|---|
|Initialization|Starting value|`i = 0`|
|Condition|Continue while true|`i < 5`|
|Update|Change counter|`i++`|

> [!tip] Memory trick **Start → Check → Execute → Update → Repeat.**

## 7.2 While loop

A `while` loop repeats as long as its condition is true.

```bash
while [[ condition ]]; do
    commands
done
```

Example:

```bash
count=0

while (( count < 3 )); do
    echo "$count"
    ((count++))
done
```

Output:

```text
0
1
2
```

> [!warning] Avoid infinite loops Make sure something inside the loop eventually changes the condition.
> 
> Otherwise, the loop may never stop.

## 7.3 Until loop

An `until` loop repeats while its condition is false. It stops when the condition becomes true.

```bash
until [[ condition ]]; do
    commands
done
```

Example:

```bash
count=0

until (( count == 3 )); do
    echo "$count"
    ((count++))
done
```

Output:

```text
0
1
2
```

### While vs Until

This is one of the most important Bash concepts to remember.

|While|Until|
|---|---|
|Runs while condition is TRUE|Runs while condition is FALSE|
|Stops when condition becomes FALSE|Stops when condition becomes TRUE|

> [!success] Easy memory trick
> 
> - `while` = Keep going WHILE true.
> - `until` = Keep going UNTIL true.

## 7.4 Break and Continue

These control the execution of loops.
`break`: Immediately exits the loop.
`continue`: Skips the current iteration and moves to the next one.

```bash
for i in {1..10}; do
        if (( i%3 == 0 )); then
                continue
        fi
        printf "$i " # printing value
        if (( i == 8 )); then
                printf "\n"
                break
        fi
done
```

Output:

```text
1 2 4 5 7 8
```

> [!important] Remember the difference
> 
> - `break` → Stop the loop completely.
> - `continue` → Skip this round, continue looping.

## 7.5 Nested loops

A nested loop means putting one loop inside another.

Example:

```bash
for row in 1 2 3; do

    for col in 1 2; do
        echo "row=$row col=$col"
    done

done
```

Output:

```text
row=1 col=1
row=1 col=2
row=2 col=1
row=2 col=2
row=3 col=1
row=3 col=2
```

### How nested loops work

1. Outer loop starts.
2. Inner loop runs completely.
3. Outer loop moves to its next iteration.
4. Inner loop runs again.

> [!tip] Remember The inner loop finishes all its iterations before the outer loop moves forward.

### Breaking multiple loop levels

By default, `break` and `continue` affect the innermost loop.

Use a number to control multiple levels:

```bash
break 2
```

Exits two nested loop levels.

```bash
continue 2
```

Skips to the next iteration of the second enclosing loop.

# 9. Bash Functions & Script Arguments

> [!summary] Key idea
> Functions reuse commands inside a script; arguments pass values to scripts or functions.

## Functions

![](https://external-content.duckduckgo.com/iu/?u=https%3A%2F%2Ftse2.mm.bing.net%2Fth%2Fid%2FOIP.4mRyAgSJnHa82GwWGS_mfgHaEK%3Fr%3D0%26pid%3DApi&f=1&ipt=2e3f9c84565144fbe878248ef794581ea2b1c578a2bde4f3943a6d9e719efef0&ipo=images)

```bash
greet() {
  local name="$1"
  echo "Hello, $name!"
}

greet "Liam"
```

- Define: `name() { commands; }`
- Call: `name`
- Arguments: `$1`, `$2`, …
- `local` keeps a variable inside the function.
- Use `return` for an exit status; print data to capture it: `result=$(function)`

## Script arguments

Arguments follow the script name when you run it:

```bash
#!/bin/bash
echo "Hello, $1!"
echo "Today is $2."
```

```bash
./greet.sh Liam Monday
```

| Variable | Meaning |
|---|---|
| `$0` | Script name |
| `$1`, `$2`, … | Positional arguments |
| `$#` | Number of arguments |
| `"$@"` | All arguments, kept separate |

Quote arguments containing spaces: `./greet.sh "Liam Smith" Monday`.

## Useful patterns

Loop through every argument:

```bash
for item in "$@"; do
  echo "$item"
done
```

Require an argument:

```bash
if [ "$#" -lt 1 ]; then
  echo "Usage: $0 name"
  exit 1
fi
```

Set a default when an argument is missing:

```bash
name="${1:-World}"
```

- **Define:** `name() { commands; }`
- **Call:** `name`
- **Arguments:** `$1`, `$2`, …
- **Local variable:** `local name="$1"`
- **Return data:** print it, then capture with `result=$(function)`
- **Exit status:** `return 0` for success; nonzero for failure

```bash
#! /bin/bash
add() {
        first=$1                    # taking first argument
        second=$2                   # taking second argument
        echo $(( first + second ))  # returning result
}
result=$(add $1 $2)                 # taking argument from terminal
echo "Your result: $result"
```

Output:

```bash
localhost:/tmp/tmp.jHIfak:~$ bash fun.sh 3 12
Your result: 15
```

# 10. `read`

![pic-read|left|200](https://external-content.duckduckgo.com/iu/?u=https%3A%2F%2Ftse2.mm.bing.net%2Fth%2Fid%2FOIP.GELp8r3IdVUgFsZk6VjtwgHaEK%3Fr%3D0%26pid%3DApi&f=1&ipt=9a6b53486f459c826e9e2961f8eaec1d7b6c9f3e53f0d9664ef5f0559e5e2de0&ipo=images)

```bash
#! /bin/bash

# take input
read -p "username: " usrname    # key shows
read -sp "password: " passwd    # key not shows

printf "\nMr. $usrname, hahaha. Your password is $passwd\n"
```

Output

```bash
localhost:~$ bash enter.sh
username: hello
password:
Mr. hello, hahaha. Your password is world
```

## Options Overview

- `-p "text"`: Show a prompt
- `-s`: Do not show what is typed
- `-r`: Keep backslashes as normal characters
- `-t 5`: Stop waiting after 5 seconds
- `-n 1`: Stop after 1 character, without waiting for Enter

# What is an Exit Code?

Every command returns a number when it finishes, called the **exit code** (or exit status).

- `0` means the command **succeeded**
- Any other number (1-255) means something **went wrong**

## Read the Exit Code (`$?`)

The special variable `$?` holds the exit code of the last command:

```bash
ls names.txt
names.txt
echo $?
0
```

### Common Exit Codes

- `0`: Success
- `1`: General error
- `2`: Wrong use of a command (for example a bad option)
- `126`: The command exists but cannot be run (no permission)
- `127`: Command not found
- `130`: The script was stopped with Ctrl+C

## Run Only on Success (`&&`)

`&&` runs the next command only if the first one succeeded (exit code 0):

```bash
mkdir backup && cd backup && pwd
/home/user/backup
```

## Run Only on Failure (`||`)

`||` runs the next command only if the first one failed:

```bash
cat missing.txt 2> /dev/null || echo "File not found"
File not found
```

# The `trap` Command

The `trap` command runs a command when your script receives a **signal**, or when it exits. It is most often used to clean up, for example to delete temporary files, even if the script is stopped early.

## Syntax

```bash
trap 'commands' SIGNAL
```

Common signals:

- `EXIT`: The script ends, for any reason
- `INT`: The user pressed Ctrl+C
- `TERM`: The script was asked to stop (for example by `kill`)
- `ERR`: A command failed

## Clean Up Temporary Files

Put the cleanup code in a function, and call it from the trap. The temporary file is removed even if the script fails or is stopped:

```bash
#!/bin/bash
tmpfile=$(mktemp)
cleanup() {
  rm -f "$tmpfile"
  echo "Removed the temporary file"
}
trap cleanup EXIT
echo "data" > "$tmpfile"
echo "Using the temporary file"
```

Output

```bash
user@localhost:~$ ./cleanup.sh
Using the temporary file
Removed the temporary file
```

# Sleep

![sleep|left|300](https://external-content.duckduckgo.com/iu/?u=https%3A%2F%2Ftse4.mm.bing.net%2Fth%2Fid%2FOIP.0AySa0XfG8NMM5VUoVXtkgHaEK%3Fr%3D0%26pid%3DApi&f=1&ipt=8d7c2ed4a51a7c9a9e537f2b6c77640bbf9864de00bc7c885966cacf6a48d0cd&ipo=images)

In Bash, `sleep` pauses for a duration, usually in seconds:

```bash
sleep 5       # pause for 5 seconds
sleep 0.5     # pause for half a second
sleep 2m      # pause for 2 minutes
```

# Bash `crontab` Command - Schedule Tasks

The `cron` system is a time-based job scheduler in Unix-like operating systems. It automates the execution of tasks (known as cron jobs) at specified intervals. While `cron` is the background service that runs these tasks, `crontab` is the command used to manage them.

> There is no direct "cron" command; instead, you use `crontab` to set up and control cron jobs.

![](https://external-content.duckduckgo.com/iu/?u=https%3A%2F%2Ftse2.mm.bing.net%2Fth%2Fid%2FOIP.HI9NSCNjU07QL8hrSGl9QwHaEK%3Fr%3D0%26pid%3DApi&f=1&ipt=382318f97c8a602be59a913dd72f16e528c578b05011cb5a92a30467e2efd29f&ipo=images)
## Crontab Syntax

The basic syntax of the `crontab` command is:

```bash
crontab [options]
```

### Options

- `-e`: Edit the crontab file for the current user.
- `-l`: List the crontab entries for the current user.
- `-r`: Remove the crontab file for the current user. This deletes the whole crontab without asking for confirmation.

## Setting Up Cron Jobs

Cron jobs are defined using a specific syntax in the crontab file. Each line in the file represents a task and follows this format:

```bash
* * * * * command_to_execute
```

- **Minute**: 0-59
- **Hour**: 0-23
- **Day of Month**: 1-31
- **Month**: 1-12
- **Day of Week**: 0-7 (0 and 7 are Sunday)

Each asterisk can be replaced with a specific value or range to schedule the command at specific times.

> Creating schedule: https://crontab.guru/ 

### Example: Schedule a Task

To run a script every day at midnight, open your crontab with `crontab -e` and add this line:

```bash
0 0 * * * /path/to/script.sh
```

This entry will execute `/path/to/script.sh` every day at 00:00 (midnight).

