# Week 2 – Linux Administration and Troubleshooting

Hands-on practice with Linux administration on an **Amazon Linux EC2 instance**: files, permissions, processes, services, logs, Bash scripting, users, groups, sudo, cron, and SSH key-based authentication.

## Table of Contents

- [Overview](#overview)
- [Day 1 – Filesystem and Permissions](#day-1--filesystem-and-permissions)
- [Day 2 – File Operations, Grep, Redirection and Find](#day-2--file-operations-grep-redirection-and-find)
- [Day 3 – Processes, systemd, Services and Cron](#day-3--processes-systemd-services-and-cron)
- [Day 4 – Bash Scripting](#day-4--bash-scripting)
- [Day 5 – Service Troubleshooting](#day-5--service-troubleshooting)
- [Day 6 – Users, Groups, Sudo and SSH Keys](#day-6--users-groups-sudo-and-ssh-keys)
- [Command Cheat Sheet](#command-cheat-sheet)
- [Week 2 Outcome](#week-2-outcome)

---

## Overview

| Item | Details |
|------|---------|
| Environment | Amazon Linux EC2 instance |
| Access | SSH from Windows (PowerShell) |
| Focus | Linux administration and troubleshooting |

---

## Day 1 – Filesystem and Permissions

**Topics:** Linux filesystem, `pwd`, `ls`, `cd`, file permissions, `chmod`, owner/group/others, read/write/execute.

### Hands-on

Launched an Amazon Linux EC2 instance and connected via SSH, then explored the filesystem:

```bash
pwd
ls
cd /
ls
cd ~
```

Created a test file and checked its permissions:

```bash
touch test.txt
ls -l test.txt
```

Changed permissions:

```bash
chmod u-w test.txt   # remove write permission for the owner
chmod u+w test.txt   # add it back
```

### What I Learned

Linux uses permissions to control who can read, write, or execute a file.

| Permission group | Meaning |
|------------------|---------|
| Owner | The user who owns the file |
| Group | Users in the file's group |
| Others | Everyone else |

| Symbol | Permission |
|--------|------------|
| `r` | Read |
| `w` | Write |
| `x` | Execute |

---

## Day 2 – File Operations, Grep, Redirection and Find

**Topics:** `cp`, `mv`, `rm`, `cat`, `grep`, `find`, output redirection, pipes.

### Hands-on

Set up a practice directory and files:

```bash
mkdir day2-practice
cd day2-practice
touch app.log notes.txt backup.txt
```

Copy, move, and rename:

```bash
cp notes.txt notes-copy.txt
mv backup.txt backup-old.txt
```

Output redirection:

```bash
echo "First Line" > notes.txt     # overwrite
echo "Second Line" >> notes.txt   # append
cat notes.txt
```

Created a sample log file:

```bash
echo "INFO Application started" > app.log
echo "INFO User login successful" >> app.log
echo "WARNING Disk usage is high" >> app.log
echo "ERROR Database connection failed" >> app.log
echo "INFO Application restarted" >> app.log
echo "ERROR Database connection failed" >> app.log
```

Searching the log:

```bash
grep "ERROR" app.log              # find errors
grep -n "ERROR" app.log           # show line numbers
grep -i "error" app.log           # case-insensitive
grep "ERROR" app.log > errors.log # save matches to a file
grep "ERROR" app.log | wc -l      # count matches using a pipe
```

Finding files:

```bash
find . -name "app.log"
find . -name "*.log"
```

### What I Learned

- `>` overwrites a file
- `>>` appends to a file
- `|` passes the output of one command to another

---

## Day 3 – Processes, systemd, Services and Cron

**Topics:** processes, PID, `ps`, systemd, `systemctl`, Nginx, cron, `crond`.

### Processes

```bash
ps                              # basic process list
ps aux                          # detailed process list
ps -p 1 -o pid,comm,args        # inspect PID 1
```

PID 1 was `systemd`.

### Nginx

```bash
sudo dnf install nginx -y
sudo systemctl status nginx
sudo systemctl start nginx
sudo systemctl stop nginx
sudo systemctl start nginx
```

### Cron

```bash
sudo dnf install cronie -y
sudo systemctl start crond
sudo systemctl status crond
crontab -e
```

Added this cron job (runs every minute):

```cron
* * * * * date >> /home/ec2-user/cron-test.log
```

Verified it:

```bash
crontab -l
cat /home/ec2-user/cron-test.log
```

### What I Learned

- A **process** is a running instance of a program, and each has a **PID**.
- **systemd** is the main system and service manager; `systemctl` starts, stops, restarts, and checks services.
- **Cron** runs commands automatically on a schedule.

---

## Day 4 – Bash Scripting

**Topics:** Bash scripts, variables, conditions, command substitution, disk usage, memory usage.

### Hands-on

Created `/home/ec2-user/day4-scripting/system-check.sh`, which checks disk and memory usage and prints a warning when usage reaches **80% or higher**.

```bash
#!/bin/bash

echo "System Check"
echo "------------"

name="Linux"
echo "Operating System: $name"

echo ""
echo "Disk Usage:"
df -h /

disk_usage=$(df / | awk 'NR==2 {print $5}' | tr -d '%')

if [ "$disk_usage" -ge 80 ]; then
    echo "WARNING: Disk usage is high!"
else
    echo "Disk usage is normal."
fi

echo ""
echo "Memory Usage:"
free -h

memory_usage=$(free | awk '/Mem:/ {printf "%.0f", ($3/$2)*100}')

if [ "$memory_usage" -ge 80 ]; then
    echo "WARNING: Memory usage is high!"
else
    echo "Memory usage is normal."
fi
```

Make it executable and run it:

```bash
chmod +x system-check.sh
./system-check.sh
```

### What I Learned

How to write a Bash script using variables, commands, command substitution, and `if` conditions to monitor system resources.

---

## Day 5 – Service Troubleshooting

**Topics:** `systemctl status`, `journalctl`, service troubleshooting, Nginx logs.

### Hands-on

```bash
sudo systemctl start nginx
sudo systemctl status nginx

# Intentionally break it
sudo systemctl stop nginx
sudo systemctl status nginx        # shows: inactive

# Investigate
sudo journalctl -u nginx           # all logs for the service
sudo journalctl -u nginx -n 10     # latest 10 entries

# Fix it
sudo systemctl start nginx
sudo systemctl status nginx
```

### What I Learned

How to troubleshoot a Linux service: check its status with `systemctl`, read its logs with `journalctl`, then fix and verify.

---

## Day 6 – Users, Groups, Sudo and SSH Keys

**Topics:** Linux users and groups, `wheel` group, `sudo`, SSH keys, `authorized_keys`, key-based authentication.

### Create a user with sudo access

```bash
whoami
id
sudo useradd devuser
sudo usermod -aG wheel devuser
id devuser
sudo -l -U devuser
```

### Set up SSH key authentication

On the server:

```bash
sudo mkdir -p /home/devuser/.ssh
sudo chmod 700 /home/devuser/.ssh
sudo touch /home/devuser/.ssh/authorized_keys
sudo chmod 600 /home/devuser/.ssh/authorized_keys
sudo chown -R devuser:devuser /home/devuser/.ssh
```

On Windows (PowerShell), generate an Ed25519 key:

```powershell
ssh-keygen -t ed25519 -f "$env:USERPROFILE\.ssh\devuser_key"
```

Add the **public key** (`devuser_key.pub`) to `/home/devuser/.ssh/authorized_keys`, then connect:

```powershell
ssh -i "$env:USERPROFILE\.ssh\devuser_key" devuser@<EC2_PUBLIC_DNS>
```

Verify:

```bash
whoami
# devuser
```

### ⚠️ Security Note

- **Never share or upload your private key** (for example, to GitHub).
- Only the **public key** (`.pub`) goes into `authorized_keys`.
- Consider adding key patterns (e.g. `*.pem`, `*_key`) to `.gitignore`.

### Linux User vs AWS IAM User

`devuser` is a **Linux user inside the EC2 server**. It is **not** an AWS IAM user.

```
AWS Account
│
├── IAM User: cloud-admin
│   └── AWS permissions
│
├── IAM User: s3-readonly
│   └── AWS permissions
│
└── EC2 Instance
    │
    ├── Linux User: ec2-user
    │
    └── Linux User: devuser
        ├── SSH key login
        └── wheel group → sudo
```

### What I Learned

How Linux users and groups work, how the `wheel` group grants sudo access, and how to configure SSH key-based authentication for a non-root user.

---

## Command Cheat Sheet

| Command | Purpose |
|---------|---------|
| `pwd` | Show current directory |
| `ls` | List files and directories |
| `cd` | Change directory |
| `mkdir` | Create a directory |
| `touch` | Create a file |
| `cp` | Copy files |
| `mv` | Move or rename files |
| `rm` | Remove files |
| `cat` | Display file contents |
| `grep` | Search text |
| `find` | Find files |
| `ps` | View running processes |
| `systemctl` | Manage services |
| `journalctl` | View service/system logs |
| `chmod` | Change file permissions |
| `chown` | Change file ownership |
| `sudo` | Run commands with elevated privileges |
| `useradd` | Create a Linux user |
| `usermod` | Modify a Linux user |
| `id` | Display user and group information |
| `crontab` | Manage scheduled cron jobs |
| `ssh` | Connect to a remote server |

---

## Week 2 Outcome

By the end of Week 2, I practiced basic Linux administration on an AWS EC2 instance. I can now:

- [x] Navigate the Linux filesystem
- [x] Understand and change file permissions
- [x] Create, copy, move, and remove files
- [x] Search files and logs with `grep` and `find`
- [x] Use redirection and pipes
- [x] Understand processes and PIDs
- [x] Manage services with `systemctl`
- [x] Install and manage Nginx
- [x] Create and manage cron jobs
- [x] Write a Bash system-check script
- [x] Troubleshoot services with `journalctl`
- [x] Create Linux users and groups
- [x] Configure sudo access
- [x] Configure SSH key-based authentication
