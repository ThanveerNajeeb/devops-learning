#!/bin/bash
if ls /nonexistent > /dev/null 2>&1; then
  echo "OK: found"
else
  echo "FAIL: not found"
fi