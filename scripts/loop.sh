#!/bin/bash
for SERVICE in nginx ssh cron; do
  echo "Checking $SERVICE"
done
echo "Last command exit code: $?"
ls /nonexistent
echo "Exit code of ls: $?"