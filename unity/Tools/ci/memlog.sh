#!/usr/bin/env bash
# Logs the runner's RAM, swap, load and the Unity container's memory every 30 s.
# The build starts it in the background before a Unity step and prints it after, so a step that hangs,
# times out or swaps itself to a crawl shows what the runner was doing.
while true; do
  m=$(free -m | awk '/^Mem:/{print "ram used "$3" MB, available "$7" MB"} /^Swap:/{print "swap used "$3" MB"}' | paste -sd',' - | sed 's/,/, /')
  c=$(docker stats --no-stream --format '{{.MemUsage}}' 2>/dev/null | head -n 1)
  echo "$(date -u +%H:%M:%S) ${m}, load $(cut -d' ' -f1 /proc/loadavg), unity container ${c:-none}"
  sleep 30
done
