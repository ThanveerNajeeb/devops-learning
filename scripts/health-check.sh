#!/bin/bash
echo "=== Health check ==="
echo "Host: $(hostname)"
echo "Time: $(date)"
DISK=$(df -h / | awk 'NR==2 {print $5}')
echo "Disk used: $DISK"
if systemctl is-active --quiet nginx; then
  echo "Nginx: running"
else
  echo "Nginx: down"
fi

CODE=$(curl -s -o /dev/null -w "%{http_code}" http://localhost)
if [ "$CODE" = "___" ]; then
  echo "Website: OK ($CODE)"
else
  echo "Website: FAIL ($CODE)"
fi