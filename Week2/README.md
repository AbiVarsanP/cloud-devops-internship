📘 WEEK 2 — Linux Administration & Troubleshooting

Topic: Linux Administration
Duration: 7 Days
Platform: AWS EC2
Operating System: Amazon Linux 2023

1. Overview

During Week 2, I learned the basics of Linux administration and practiced working with files, permissions, processes, services, logs, Bash scripting, users, groups, sudo, cron, and SSH key-based authentication.

I used an AWS EC2 Linux instance for the hands-on practice.

Day 1 — Linux Filesystem & Permissions
Topics Learned
Linux filesystem
pwd
ls
cd
File permissions
chmod
Read, write, and execute permissions
Hands-on

Connected to the EC2 instance using SSH and explored the Linux filesystem.

Created a test file:

touch test.txt

Checked permissions:

ls -l

Changed permissions:

chmod u-w test.txt
chmod u+w test.txt
What I Learned

Linux permissions are divided into:

Owner | Group | Others

And the basic permissions are:

r = read
w = write
x = execute
Day 2 — File Operations & Text Processing
Topics Learned
cp
mv
rm
cat
grep
find
Output redirection
Pipes
Hands-on

Created and worked with files:

cp notes.txt notes-copy.txt
mv backup.txt backup-old.txt
rm notes-copy.txt

Practiced output redirection:

echo "First Line" > notes.txt
echo "Second Line" >> notes.txt

Created a sample log file and searched it using grep:

grep "ERROR" app.log
grep -n "ERROR" app.log
grep "WARNING" app.log

Redirected matching results:

grep "ERROR" app.log > errors.log

Counted matching lines:

grep "ERROR" app.log | wc -l

Used find:

find . -name "app.log"
find . -name "*.log"
What I Learned

I learned how to manage files and search through log files using Linux commands.

Day 3 — Processes, Services & Cron
Topics Learned
Linux processes
PID
ps
systemd
systemctl
Nginx
Cron
crond
Hands-on

Checked running processes:

ps
ps aux

Checked the systemd process:

ps -p 1 -o pid,comm,args

Installed Nginx:

sudo dnf install nginx -y

Managed Nginx:

sudo systemctl start nginx
sudo systemctl stop nginx
sudo systemctl status nginx

Installed cron:

sudo dnf install cronie -y

Started the cron service:

sudo systemctl start crond

Created a cron job:

* * * * * date >> /home/ec2-user/cron-test.log

This automatically writes the current date and time to a log file every minute.

What I Learned

I learned that systemd manages services on Linux and systemctl is used to start, stop, restart, and check services.

I also learned that cron is used to automatically run commands at scheduled times.

Day 4 — Bash Scripting
Topics Learned
Bash scripts
Variables
Conditions
Commands
Disk usage
Memory usage
Hands-on

Created:

/home/ec2-user/day4-scripting/system-check.sh

The script checks disk and memory usage.

Script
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

Run the script:

cd ~/day4-scripting
./system-check.sh
What I Learned

I learned how Bash scripts can automate system checks instead of manually running every command.

Day 5 — Service Troubleshooting
Topics Learned
systemctl status
journalctl
Service troubleshooting
Reading service logs
Hands-on

Intentionally stopped Nginx:

sudo systemctl stop nginx

Checked the service:

sudo systemctl status nginx

Checked Nginx logs:

sudo journalctl -u nginx

Checked the latest log entries:

sudo journalctl -u nginx -n 10

Started Nginx again:

sudo systemctl start nginx

Verified that it was running:

sudo systemctl status nginx
What I Learned

I learned how to troubleshoot a Linux service by checking its current status and reading its logs.

Day 6 — Users, Groups, Sudo & SSH Keys
Topics Learned
Linux users
Linux groups
sudo
wheel group
SSH keys
authorized_keys
Hands-on

Created a new Linux user:

sudo useradd devuser

Added the user to the wheel group:

sudo usermod -aG wheel devuser

Checked the user:

id devuser

Configured the user's SSH directory and authorized_keys.

Created an Ed25519 SSH key pair on Windows:

ssh-keygen -t ed25519 -f "$env:USERPROFILE\.ssh\devuser_key"

Connected to the EC2 instance using the new key:

ssh -i "$env:USERPROFILE\.ssh\devuser_key" devuser@YOUR_EC2_DNS

Successfully logged in as:

devuser
Important Understanding

devuser is a Linux user inside the EC2 server.

It is not an AWS IAM user.

AWS Account
│
├── IAM User
│   └── cloud-admin
│
├── IAM User
│   └── s3-readonly
│
└── EC2 Instance
    │
    ├── Linux User
    │   └── ec2-user
    │
    └── Linux User
        └── devuser
Day 7 — Review & Documentation
Hands-on Completed
Reviewed Week 2 topics
Finalized the Bash system-check script
Created this README
Documented the Linux commands and hands-on activities
Final Bash Script

Location:

/home/ec2-user/day4-scripting/system-check.sh

Purpose:

Check disk usage
Check memory usage
Display warning when usage is 80% or higher

Run:

cd ~/day4-scripting
./system-check.sh
Important Commands Learned
Command	Purpose
pwd	Show current directory
ls	List files
cd	Change directory
touch	Create a file
cp	Copy files
mv	Move or rename files
rm	Remove files
cat	Display file contents
grep	Search text
find	Find files
ps	View processes
chmod	Change permissions
systemctl	Manage services
journalctl	View service/system logs
crontab	Manage scheduled jobs
sudo	Run commands with elevated privileges
ssh	Connect to a server
Week 2 Overall Learning

During Week 2, I learned the basics of Linux administration using an AWS EC2 instance.

I practiced:

Linux filesystem navigation
File permissions
File operations
Log searching
grep, find, pipes, and redirection
Linux processes
systemd and services
Nginx
Cron jobs
Bash scripting
Disk and memory monitoring
Service troubleshooting
Linux users and groups
Sudo access
SSH key-based authentication
