# Scripting for Cybersecurity — Practical Test 1

**Duration:** 120 minutes
**Total marks:** 100
**Environment:** Linux terminal with Bash, GitHub Codespaces

## Rules

- Your own Github lab repository and notes can be used during the test.

- Github Codespaces and terminal can be used during the test.

- Internet access, AI tools, and communication with other people are not permitted during the test, except for the initial download of the exam data and the submission of the results by committing them to the repository.

- A script that does not run, or that crashes, can still earn partial marks.

- Please run the following command in the terminal at the beginning of the test to record all the commands you will type.
  
  ```bash
  script --timing=time.log session.log
  ```

- Please run the following command in the terminal at the end of the test. You will get session.log and time.log, which you have to commit to your github repository.
  
  ```bash
  exit
  ```

## Setup (not marked)

Create a file called `answers.txt`. For **each** question, record the command you run, along with its **direct** **output** in the following format:

```text
A1
Command: <your command>
Answer: <command output>
...

B3
Command: ./sweep.sh
Answer: <command output>
```

**All your scripts and your `answers.txt` go directly in `Test1B`**. Every script must be **tested and run**. The script's output, including the command used to run the script, must be copied into `answers.txt`.

## The scenario

The server 10.0.0.10 was reported for suspicious activity. Its logs, configuration files and some files from its disk have been collected into `exam-data/case/`, and threat intelligence and the account list are in `exam-data/intel/`. Your job is to triage the collection with command-line tools and scripts.

---

# Section A: Command-line triage (20 marks)

**A1.** Use a command to identify the real type of every file in `exam-data/case/evidence`. Find at least **one** file whose content does not match its extension, and state what it is really.

**A2.** Use a command to calculate the SHA-256 or MD5 hash of every file in `exam-data/case/evidence/`.

---

# Section B: Scripts (80 marks)

## B1. `confcheck.sh` (20 marks)

Write `confcheck.sh`, which takes **one** configuration file as an argument and reports on it.

1. If the number of arguments is not exactly one, print a usage message to standard error and exit with code **1**.

2. If the file does not exist, print an error to standard error and exit with code **2**.

3. Otherwise print, each on its own line, using command substitution:
   
   - `File`: the file name (without the directory);
   
   - `Port`: the value of the `port` setting, or `none` if the file has no `port=` line;
   
   - `Status`: `privileged port` if the port number is below 1024, `unprivileged port` if it is 1024 or above, or `no port configured` if the file has no `port=` line.

4. Exit with code **0**.

Example output for `./confcheck.sh exam-data/case/configs/server.conf`(values are illustrative):

```text
File     : server.conf
Port     : 443
Status   : privileged port
```

Test it with `exam-data/case/configs/app.conf`, `exam-data/case/backups/config.old`, `exam-data/case/configs/backup.conf`, a file name that does not exist, and no arguments. After each test, print the exit code. Copy the direct output of each test to `answers.txt`.

## B2. `check_ip.sh` (20 marks)

Write `check_ip.sh`, which takes **one** IP address as an argument and investigates it.

1. If the argument does not look like an IPv4 address (four groups of digits separated by dots), print an error and exit with code **1**.

2. Count the `Failed password` lines for that **exact** address in `exam-data/case/logs/auth.log`. Make sure that searching for `10.10.0.2` would **not** also count lines for `10.10.0.21`.

3. Classify the number of failed attempts using an **`if`/`elif` statement**, then print the risk level.
   
   | Failed attempts | Risk   |
   | --------------- | ------ |
   | 0               | NONE   |
   | 1–4             | LOW    |
   | 5–9             | MEDIUM |
   | 10 or more      | HIGH   |

Example output (values are illustrative):

```text
Failed   : 7
Risk     : MEDIUM
```

Run the `check_ip.sh` script for `203.0.113.10`, `198.51.100.77`, `192.168.1.20`, `203.0.113.1` and `abc`. Copy the direct output to `answers.txt`.

## B3. `sweep.sh` (20 marks)

**IOC sweep.** Check every indicator in `exam-data/intel/iocs.txt` against every file matching `exam-data/case/logs/*.log`.

- For each indicator and log where the indicator appears, print the indicator, the log's file name and the number of matching lines. Match indicators as fixed strings and whole words.
- After each indicator, print how many logs it was seen in.
- At the end, print the total number of matching lines across all indicators and logs.

Example output (values are illustrative):

```text
203.0.113.10  auth.log    12
203.0.113.10  access.log   3
203.0.113.10  seen in 2 logs
...
Total matching lines: 47
```

Run `sweep.sh` and copy its direct output to `answers.txt`.

## B4. `accounts.sh` (20 marks)

Loop over `exam-data/intel/users.csv` with a `while` loop that splits each line into fields:

1. Skip the header line.

2. For each account, print the username, status, department, the number of `Accepted password` lines for that user in `exam-data/case/logs/auth.log`, and the number of **different** source IP addresses those logins came from, in the format:
   
   ```text
   alice | active | Computing | logins: N | sources: M
   ```

Run `accounts.sh` and copy its direct output to `answers.txt`.

# Submit

Make sure all scripts, `answers.txt`, `time.log`, and `session.log`, are in the `Test1B` folder. Commit the `Test1B` folder to your existing module repository (remove the exam-data folder before committing your code).

# End of Test
