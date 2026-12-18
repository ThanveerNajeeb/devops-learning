#!/bin/bash
echo "=== Health check ==="
echo "Host: $(hostname)"
echo "Time: $(date)"
STATUS=0
DISK=$(df -h / | awk 'NR==2 {print $5}')
echo "Disk used: $DISK"
DISK_NUM=${DISK%\%}
if [ "$DISK_NUM" -gt 80 ]; then
  echo "Disk: WARNING (over 80%)"
  STATUS=1
else
  echo "Disk: OK"
fi
if systemctl is-active --quiet nginx; then
  echo "Nginx: running"
else
  echo "Nginx: down"
  STATUS=1
fi

CODE=$(curl -s -o /dev/null -w "%{http_code}" http://localhost)
if [ "$CODE" = "200" ]; then
  echo "Website: OK ($CODE)"
else
  echo "Website: FAIL ($CODE)"
  STATUS=1
fi
if [ "$STATUS" = "0" ]; then
  echo "RESULT: HEALTHY"
else
  echo "RESULT: UNHEALTHY"
fi
exit $STATUS