#!/bin/bash
DISK=$(df / | awk 'NR==2 {print $5}' | tr -d '%')
echo "Disk used: ${DISK}%"

if [ "$DISK" -gt 80 ]; then
  echo "WARNING: disk 80% se zyada bhar gayi!"
else
  echo "Disk OK"
fi

CODE=$(curl -s -o /dev/null -w "%{http_code}" http://localhost)
if [ "$CODE" = "200" ]; then
  echo "Site: UP"
else
  echo "Site: DOWN (code $CODE)"
fi

