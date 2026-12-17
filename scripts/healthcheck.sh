#!/bin/bash
# Checks HTTP status of /health.txt and logs result with timestamp

URL="http://localhost/health.txt"
LOG_FILE="$HOME/portfolio-project/healthcheck.log"
TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')

STATUS=$(curl -s -o /dev/null -w "%{http_code}" "$URL")
if [ "$STATUS" -eq 200 ]; then
    echo "$TIMESTAMP - OK (HTTP $STATUS)" | tee -a "$LOG_FILE"
    exit 0
else
    echo "$TIMESTAMP - FAIL (HTTP $STATUS)" | tee -a "$LOG_FILE" >&2
    exit 1
fi
