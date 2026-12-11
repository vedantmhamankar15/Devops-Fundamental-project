# ITVedant DevOps Fundamentals Mini Project


## Project Overview

This project focuses on deploying and managing a cloud-based Linux server using AWS and DevOps fundamentals.

The infrastructure is hosted on an AWS EC2 instance running Ubuntu Server, configured within a custom VPC with a public subnet, Internet Gateway, route table, and security group.

The project involves configuring the Ubuntu environment, installing and managing essential system packages, and deploying a basic website using the Apache web server.

Bash automation scripts are developed to perform routine administrative tasks such as server health monitoring, Apache service monitoring, and website backups. Linux system logs are also analyzed to identify failed login attempts, SSH activities, system errors, and warning messages.

Git and GitHub are used for version control, source code management, and project documentation.

## AWS Architecture

<img width="1067" height="512" alt="image" src="https://github.com/user-attachments/assets/8258ccf3-531b-4833-a29c-e023d3335789" />

## Installation Steps

1. Create a VPC.
2. Create a subnet in the newly created VPC.
3. Create a Route Table.
4. Create an Internet Gateway and attach it to the VPC.
5. Associate the subnet with the Route Table.
6. In the Route Table, add a route with destination 0.0.0.0/0 and target the Internet Gateway.
7. Create an EC2 instance in the newly created VPC with HTTP, HTTPS, and SSH enabled.
8. Update the APT package repository.
9. Upgrade all installed packages using APT.
10. Install Nginx.
11. Edit the Nginx HTML file to create a static webpage.
12. Create a directory named DevOps-Fundamentals-Project.
13. Create scripts for health checking, server monitoring, website backup, and log monitoring.
14. Initialize the directory using Git, stage all files, and commit the changes.
15. Add the remote repository URL as the Git origin.
16. Push the project to the remote GitHub repository.

## Commands Used

1. Update package repository
sudo apt update

2. Upgrade installed packages
sudo apt upgrade -y

3. Install Nginx
sudo apt install nginx -y

4. Check Nginx status
sudo systemctl status nginx

5. Enable Nginx at startup
sudo systemctl enable nginx

6. Start Nginx
sudo systemctl start nginx

7. Edit Nginx default HTML file
sudo vim /var/www/html/index.html

8. Create project directory
mkdir DevOps-Fundamentals-Project

9. Navigate to project directory
cd DevOps-Fundamentals-Project

10. Create Bash scripts
touch health-check.sh
touch server-monitor.sh
touch website-backup.sh
touch log-monitoring.sh

11. Create project documentation
touch README.md
touch log-report.txt

12. Create screenshots directory
mkdir screenshots

13. Initialize Git repository
git init

14. Configure Git username
git config --global user.name "Your Name"

15. Configure Git email
git config --global user.email "your-email@example.com"

16. Stage all files
git add .

17. Commit changes
git commit -m "Initial project commit"

18. Add remote GitHub repository
git remote add origin https://github.com/USERNAME/DevOps-Fundamentals-Project.git

19. Rename branch to main
git branch -M main

20. Push to GitHub
git push -u origin main

## Folder Structure

```text
DevOps-Fundamentals-Project/
│
├── README.md
├── index.html
├── health-check.sh
├── server-monitor.sh
├── website-backup.sh
├── log-monitoring.sh
├── log-report.txt
│
├── screenshots/
│   ├── aws-architecture.png
│   ├── aws-setup.png
│   ├── website.png
│   └── github.png
│
└── documentation/
    └── Project_Report.pdf
```

## Challenges Faced 

One of the main challenges I faced was monitoring and analyzing Linux system logs. Identifying failed SSH login attempts, successful login activities, system errors, and warning messages was initially difficult.

I explored Linux log files such as /var/log/auth.log and /var/log/syslog and used commands like grep, journalctl, and tail to filter and analyze log entries.

## Learning Outcomes

Learned AWS VPC, Subnet, Internet Gateway, and Route Table configuration.

Gained practical experience in launching and managing EC2 instances.

Learned Ubuntu Linux administration and package management.

Understood Nginx installation and website deployment.

Developed Bash scripts for server health checks and monitoring.

Learned website backup automation.

Gained experience in Linux log monitoring and troubleshooting.

Practiced Git version control and GitHub repository management.

Improved technical documentation and project deployment skills.
