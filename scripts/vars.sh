#!/bin/bash
NAME="Thanveer"
echo "Hello, $NAME"
if [ -d /etc ]; then
  echo "File exists"
else
  echo "File missing"
fi