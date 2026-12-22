#!/bin/bash
echo "===== Server Check: $(date) ====="
echo "--- Disk ---"
df -h /
echo "--- RAM ---"
free -h
echo "--- Containers ---"
docker ps --format "table {{.Names}}\t{{.Status}}"
