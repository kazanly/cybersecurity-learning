#!/bin/bash
# Auto disk-usage check: reads the real root filesystem usage and alerts if > 90%.
USAGE=$(df / | awk 'NR==2 {print $5}' | tr -d '%')
echo "Current disk usage: $USAGE%"
if [ "$USAGE" -gt 90 ]; then
  echo "ALERT: disk is $USAGE% full"
else
  echo "OK: disk at $USAGE%, normal"
fi
