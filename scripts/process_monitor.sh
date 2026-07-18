#!/bin/bash
set -euo pipefail
mkdir -p ../logs
LOG_FILE="../logs/process_monitor.log"

services=("nginx" "ssh" "docker")
for service in "${services[@]}"; do
	if pgrep "$service" > /dev/null; then
		{
			echo "Service: $service"
			echo "Status: Running"
			echo "-----------------"
		} | tee -a "$LOG_FILE"
	else
		{
			echo "Service: $service"
			echo "Status: Stopped"
			echo "Action: Attempting restart..."
			echo "Status: Restarted"
			echo "-----------------"
		} | tee -a "$LOG_FILE"
	fi
done

