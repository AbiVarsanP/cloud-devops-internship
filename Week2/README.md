# Week 2 - Linux Administration and Troubleshooting

## Overview

During Week 2, I learned the basics of Linux administration and practiced working with files, permissions, processes, services, logs, Bash scripting, users, groups, sudo, cron, and SSH key-based authentication.

The hands-on practice was done on an Amazon Linux EC2 instance.

---

## Day 1 - Linux Filesystem and File Permissions

### Topics Learned

- Linux filesystem
- `pwd`
- `ls`
- `cd`
- File permissions
- `chmod`
- Owner, group, and others
- Read, write, and execute permissions

### Hands-on

I launched an Amazon Linux EC2 instance and connected to it using SSH.

Explored the Linux filesystem:


pwd
ls
cd /
ls
cd ~

Created a test file:

touch test.txt

Checked the file permissions:

ls -l test.txt

Changed file permissions:

chmod u-w test.txt
chmod u+w test.txt
What I Learned

Linux uses permissions to control who can read, write, or execute a file.

The three permission groups are:

Owner
Group
Others

The main permissions are:

r = read
w = write
x = execute
Day 2 - File Operations, Grep, Redirection and Find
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

Created a practice directory:

mkdir day2-practice
cd day2-practice

Created files:

touch app.log notes.txt backup.txt

Copied a file:

cp notes.txt notes-copy.txt

Moved and renamed a file:

mv backup.txt backup-old.txt

Used output redirection:

echo "First Line" > notes.txt
echo "Second Line" >> notes.txt

Displayed the file:

cat notes.txt

Created a sample log file:

echo "INFO Application started" > app.log
echo "INFO User login successful" >> app.log
echo "WARNING Disk usage is high" >> app.log
echo "ERROR Database connection failed" >> app.log
echo "INFO Application restarted" >> app.log
echo "ERROR Database connection failed" >> app.log

Searched for errors:

grep "ERROR" app.log

Displayed matching line numbers:

grep -n "ERROR" app.log

Searched without considering uppercase/lowercase:

grep -i "error" app.log

Redirected matching errors into another file:

grep "ERROR" app.log > errors.log

Counted matching lines using a pipe:

grep "ERROR" app.log | wc -l

Used find:

find . -name "app.log"
find . -name "*.log"
What I Learned

I learned how to work with files and search through log files using Linux commands.

I also learned how > overwrites a file, >> appends to a file, and | passes the output of one command to another command.

Day 3 - Processes, systemd, Services and Cron
Topics Learned
Linux processes
PID
ps
systemd
systemctl
Services
Nginx
Cron
crond
Processes

Checked running processes:

ps

Checked detailed processes:

ps aux

Checked the PID 1 process:

ps -p 1 -o pid,comm,args

The PID 1 process was systemd.

Nginx

Installed Nginx:

sudo dnf install nginx -y

Checked Nginx status:

sudo systemctl status nginx

Started Nginx:

sudo systemctl start nginx

Stopped Nginx:

sudo systemctl stop nginx

Started Nginx again:

sudo systemctl start nginx
Cron

Installed Cron:

sudo dnf install cronie -y

Started the Cron service:

sudo systemctl start crond

Checked the service:

sudo systemctl status crond

Created a cron job:

crontab -e

Added:

* * * * * date >> /home/ec2-user/cron-test.log

Checked the cron job:

crontab -l

Checked the generated log:

cat /home/ec2-user/cron-test.log
What I Learned

I learned that a process is a running instance of a program and each process has a PID.

I learned that systemd is the main system and service manager and systemctl can be used to start, stop, restart, and check services.

I also learned how Cron can automatically execute commands on a schedule.

Day 4 - Bash Scripting
Topics Learned
Bash scripts
Variables
Conditions
Command substitution
Disk usage
Memory usage
Hands-on

Created the script:

/home/ec2-user/day4-scripting/system-check.sh

The script checks disk and memory usage and displays a warning when usage reaches 80% or higher.

Final Script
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

Made the script executable:

chmod +x system-check.sh

Ran the script:

./system-check.sh
What I Learned

I learned how to create a Bash script using variables, commands, command substitution, and if conditions.

The script can check system resource usage and display a warning when usage is high.

Day 5 - Service Troubleshooting
Topics Learned
systemctl status
journalctl
Service troubleshooting
Nginx logs
Hands-on

Started Nginx:

sudo systemctl start nginx

Checked its status:

sudo systemctl status nginx

Intentionally stopped Nginx:

sudo systemctl stop nginx

Checked the service status:

sudo systemctl status nginx

The service showed that Nginx was inactive.

Checked the Nginx logs:

sudo journalctl -u nginx

Checked the latest log entries:

sudo journalctl -u nginx -n 10

Started Nginx again:

sudo systemctl start nginx

Verified the service:

sudo systemctl status nginx
What I Learned

I learned how to troubleshoot a Linux service by checking its status and logs.

I intentionally stopped Nginx, used systemctl and journalctl to investigate what happened, and then started the service again.

Day 6 - Users, Groups, Sudo and SSH Key Management
Topics Learned
Linux users
Linux groups
wheel group
sudo
SSH keys
authorized_keys
Key-based SSH authentication
Hands-on

Checked the current user:

whoami

Checked user and group information:

id

Created a new Linux user:

sudo useradd devuser

Added the user to the wheel group:

sudo usermod -aG wheel devuser

Checked the user:

id devuser

Checked sudo permissions:

sudo -l -U devuser

Created the SSH directory:

sudo mkdir -p /home/devuser/.ssh

Set the correct directory permission:

sudo chmod 700 /home/devuser/.ssh

Created the authorized_keys file:

sudo touch /home/devuser/.ssh/authorized_keys

Set the correct permission:

sudo chmod 600 /home/devuser/.ssh/authorized_keys

Set ownership:

sudo chown -R devuser:devuser /home/devuser/.ssh

Created an Ed25519 SSH key on Windows:

ssh-keygen -t ed25519 -f "$env:USERPROFILE\.ssh\devuser_key"

The public key was added to:

/home/devuser/.ssh/authorized_keys

Connected to the EC2 instance using the new key:

ssh -i "$env:USERPROFILE\.ssh\devuser_key" devuser@YOUR_EC2_DNS

Verified the user:

whoami

The result was:

devuser
Important Security Note

The SSH private key must never be shared publicly or uploaded to GitHub.

Only the public key should be placed in authorized_keys.

Linux User vs AWS IAM User

devuser is a Linux user inside the EC2 server.

It is not an AWS IAM user.

AWS Account
│
├── IAM User
│   └── cloud-admin
│       └── AWS permissions
│
├── IAM User
│   └── s3-readonly
│       └── AWS permissions
│
└── EC2 Instance
    │
    ├── Linux User
    │   └── ec2-user
    │
    └── Linux User
        └── devuser
            ├── SSH key login
            └── wheel → sudo
What I Learned

I learned how Linux users and groups work and how the wheel group provides sudo access.

I also learned how to configure SSH key-based authentication for a non-root Linux user.

Final Bash Script

The final system-check script is:

/home/ec2-user/day4-scripting/system-check.sh

Run it using:

cd ~/day4-scripting
./system-check.sh

The script checks:

Operating system
Disk usage
Memory usage
Disk usage warning
Memory usage warning
Important Linux Commands Learned
Command	Purpose
pwd	Show current directory
ls	List files and directories
cd	Change directory
mkdir	Create a directory
touch	Create a file
cp	Copy files
mv	Move or rename files
rm	Remove files
cat	Display file contents
grep	Search text
find	Find files
ps	View running processes
systemctl	Manage services
journalctl	View service/system logs
chmod	Change file permissions
chown	Change file ownership
sudo	Run commands with elevated privileges
useradd	Create a Linux user
usermod	Modify a Linux user
id	Display user and group information
crontab	Manage scheduled cron jobs
ssh	Connect to a remote server
Week 2 Final Outcome

By the end of Week 2, I practiced basic Linux administration on an AWS EC2 instance.

I learned how to:

Navigate the Linux filesystem
Understand Linux file permissions
Create, copy, move, and remove files
Search files and logs using grep and find
Use redirection and pipes
Understand Linux processes and PIDs
Manage services using systemctl
Install and manage Nginx
Create and manage Cron jobs
Write a Bash system-check script
Troubleshoot services using journalctl
Create Linux users and groups
Configure sudo access
Configure SSH key-based authentication
