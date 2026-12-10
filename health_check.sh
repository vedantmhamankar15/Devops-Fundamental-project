#!/bin/bash
echo "===================="
echo "Server Health Check"
echo "===================="
echo "Logged in user:"
whoami


echo "CPU Usage:"
top -bn1 | grep "Cpu(s)"


echo "Memory Usage :"
free -h


echo "Disk Usage : "
df -h


echo "Server Uptime :"
uptime


echo "Running processes :"
ps aux --sort=-%cpu | head -10

