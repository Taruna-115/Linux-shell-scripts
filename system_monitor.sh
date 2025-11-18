#!/bin/bash
# Name : Taruna Tewatia
# Roll no. : 2501730115
# Script 2 name : system_monitor.sh
# Date : 15 Nov 2025
# Purpose : Logs CPU and memory usage to a file at regular intervals

LOG_FILE="/home/taruna-tewatia/system_usage.log"
INTERVAL=5

echo "Starting CPU/memory monitoring"
echo "Logging data every $INTERVAL seconds to $LOG_FILE"
echo "$LOG_FILE"

#Infinite loop to record data at intervals
while true
do echo "Timestamp : $(date)" >> "$LOG_FILE"
   echo "CPU Usage :" >> "$LOG_FILE"
   top -b -n1 | grep "Cpu(s)" >> "$LOG_FILE"
   echo "Memory Usage :" >> "$LOG_FILE"
   free -h >> "$LOG_FILE"
   echo >> "$LOG_FILE"

   sleep "$INTERVAL"
done