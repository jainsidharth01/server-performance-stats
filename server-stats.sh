#!/bin/bash

echo "==== server performance stats ===="

#UPTIME
echo ""
echo "UPTIME:"
uptime
echo""

#CPU USAGE
echo "CPU USAGE:"
top -bn1 |grep "cpu(s)" |\
awk '{print "cpu used: " 100 - $8 "%"}'
echo ""

# MEMORY USAGE
echo " MEMORY USAGE:"
free -h
echo ""

# DISK USAGE
echo "DISK USAGE:"
df -h --total | grep total
echo ""

# TOP 5 MEMORY CONSUMING PROCESSES
echo "TOP 5 MEMORY CONSUMING PROCESSES:"
ps -eo pid,comm,%mem,%cpu --sort=-%mem | head -n 6
echo ""

# TOP 5 CPU CONSUMING PROCESSES
echo "TOP 5 CPU CONSUMING PROCESSES:"
ps -eo pid,comm,%mem,%cpu --sort=-%cpu | head -n 6
echo ""

