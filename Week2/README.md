Week 2 – Linux Administration & Troubleshooting
Overview

During Week 2, I learned the basics of Linux administration and practiced working with files, permissions, processes, services, logs, Bash scripting, users, groups, sudo, cron, and SSH keys.

All hands-on practice was done on an AWS EC2 Linux instance.

Day 1 – Linux Filesystem & File Permissions
Topics Learned
Linux filesystem
pwd
ls
cd
File permissions
Read, write, execute permissions
chmod
Hands-on

I launched an Amazon Linux EC2 instance and connected to it using SSH.

Practiced navigating the Linux filesystem:

pwd
ls
cd /
cd ~

Created a test file:

touch test.txt

Checked its permissions:

ls -l test.txt

Changed file permissions:

chmod u-w test.txt
chmod u+w test.txt
Key Learning

Linux permissions are divided into:

Owner
Group
Others

And the main permissions are:

r = read
w = write
x = execute
Day 2 – File Operations, grep, Redirection & Pipes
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

Created practice files:

touch app.log notes.txt backup.txt

Copied a file:

cp notes.txt notes-copy.txt

Renamed a file:

mv backup.txt backup-old.txt

Used output redirection:

echo "First Line" > notes.txt
echo "Second Line" >> notes.txt

Created a sample application log:

INFO Application started
INFO User login successful
WARNING Disk usage is high
ERROR Database connection failed
INFO Application restarted
ERROR Database connection failed

Searched for errors:

grep "ERROR" app.log

Displayed line numbers:

grep -n "ERROR" app.log

Saved matching lines to another file:

grep "ERROR" app.log > errors.log

Counted matching lines using a pipe:

grep "ERROR" app.log | wc -l

Found log files:

find . -name "*.log"
Key Learning

grep is useful for searching text, especially when troubleshooting log files.

Day 3 – Processes, Services, Nginx & Cron
Topics Learned
Linux processes
PID
systemd
systemctl
Services
Nginx
Cron
crond
Processes

Checked running processes:

ps
ps aux

Checked the systemd process:

ps -p 1 -o pid,comm,args

PID 1 was:

systemd
Nginx

Installed Nginx:

sudo dnf install nginx -y

Started Nginx:

sudo systemctl start nginx

Checked its status:

sudo systemctl status nginx

Stopped Nginx:

sudo systemctl stop nginx

Started it again:

sudo systemctl start nginx
Cron

Installed Cron:

sudo dnf install cronie -y

Started the cron service:

sudo systemctl start crond

Created a cron job:

* * * * * date >> /home/ec2-user/cron-test.log

This job runs every minute and writes the current date and time to:

/home/ec2-user/cron-test.log
Key Learning
systemctl is used to manage services.
crond runs scheduled cron jobs.
Nginx was used to practice service management.
Day 4 – Bash Scripting
Topics Learned
Bash scripts
Variables
Commands
Conditions
Disk usage
Memory usage

Created the script:

/home/ec2-user/day4-scripting/system-check.sh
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

Run the script:

./system-check.sh

The script checks:

Disk usage
Memory usage
Displays a warning when usage reaches 80% or higher
Day 5 – Service Troubleshooting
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

The service showed:

inactive (dead)

Checked Nginx logs:

sudo journalctl -u nginx

Checked the latest entries:

sudo journalctl -u nginx -n 10

Started Nginx again:

sudo systemctl start nginx

Verified the service:

sudo systemctl status nginx
Key Learning

When a Linux service is not working:

systemctl status
        ↓
Check service state
        ↓
journalctl
        ↓
Read service logs
        ↓
Identify the problem
        ↓
Fix / restart service
Day 6 – Users, Groups, sudo & SSH Key Authentication
Topics Learned
Linux users
Linux groups
sudo
wheel group
SSH keys
authorized_keys

Created a new Linux user:

sudo useradd devuser

Added the user to the wheel group:

sudo usermod -aG wheel devuser

Checked the user:

id devuser

Configured SSH key-based authentication.

The SSH key was generated on Windows:

ssh-keygen -t ed25519 -f "$env:USERPROFILE\.ssh\devuser_key"

The public key was added to:

/home/devuser/.ssh/authorized_keys

Connected to the EC2 instance using:

ssh -i "$env:USERPROFILE\.ssh\devuser_key" devuser@<EC2-DNS>

Successfully logged in as:

devuser
Important Difference

devuser is a Linux user inside the EC2 server.

It is not an AWS IAM user.

AWS Account
│
├── IAM User
│   ├── cloud-admin
│   └── s3-readonly
│
└── EC2 Instance
    │
    ├── Linux User
    │   └── ec2-user
    │
    └── Linux User
        └── devuser

AWS IAM users are used for AWS account access.

Linux users are used for access and permissions inside the EC2 operating system.

Important Linux Commands Learned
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
wc	Count lines/words
ps	View running processes
systemctl	Manage services
journalctl	View service/system logs
chmod	Change file permissions
sudo	Run commands with elevated privileges
useradd	Create a Linux user
usermod	Modify a Linux user
id	Display user/group information
crontab	Manage cron jobs
ssh	Connect to a server
Week 2 Troubleshooting Experience

During Week 2, I also experienced a real SSH connection problem after stopping and starting the EC2 instance.

The EC2 public IP/DNS changed after the restart.

The SSH connection initially failed with:

Connection timed out

The Security Group SSH rule was still allowing the previous public IP.

I updated the SSH inbound rule to:

My IP

After updating the Security Group, SSH access worked again.

Key Learning

EC2 public IP/DNS can change after a stop and start.

For SSH access, the Security Group should allow SSH from the correct current IP instead of opening SSH to everyone.

SSH Private Key Permission Issue

During the initial EC2 connection, SSH rejected the .pem private key because its Windows file permissions were too open.

The error included:

UNPROTECTED PRIVATE KEY FILE!

I fixed the Windows permissions using:

icacls "week2-day1-key.pem" /inheritance:r
icacls "week2-day1-key.pem" /grant "$env:USERNAME`:R"

After fixing the permissions, the SSH connection worked.

Key Learning

SSH private keys must be protected and should not be shared publicly.

Week 2 Final Bash Script

The final system monitoring script is located at:

/home/ec2-user/day4-scripting/system-check.sh

Run it with:

cd ~/day4-scripting
./system-check.sh

The script checks:

Disk Usage
     │
     ├── Below 80% → Normal
     │
     └── 80% or higher → Warning

Memory Usage
     │
     ├── Below 80% → Normal
     │
     └── 80% or higher → Warning
Week 2 Overall Learning

By completing Week 2, I practiced basic Linux administration on an AWS EC2 instance.

I learned:

Linux filesystem navigation
File permissions
File operations
Log searching
grep
find
Pipes and redirection
Linux processes
systemd
Services
Nginx
Cron jobs
Bash scripting
Service troubleshooting
systemctl
journalctl
Linux users and groups
sudo access
SSH key-based authentication
