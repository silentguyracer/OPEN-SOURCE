#!/bin/bash
# ============================================================
# Script 4: Log File Analyzer
# Author: [Your Name] | Roll No: [Your Roll Number]
# Course: Open Source Software | VIT
# Description: Reads a log file line by line and counts how
#              many lines contain a given keyword. Also prints
#              the last 5 matching lines. Accepts arguments
#              for log file path and keyword.
# Usage: ./script4_log_analyzer.sh /var/log/syslog error
#        ./script4_log_analyzer.sh /var/log/kern.log kernel
# ============================================================

# --- Command-line arguments ---
LOGFILE=${1:-"/var/log/syslog"}     # Default log: syslog (Ubuntu). Use kern.log for kernel events
KEYWORD=${2:-"error"}               # Default search keyword is 'error' (case-insensitive)

# Counter for matching lines
COUNT=0

echo "================================================================"
echo "           LOG FILE ANALYZER                                    "
echo "================================================================"
echo "  Log File : $LOGFILE"
echo "  Keyword  : '$KEYWORD' (case-insensitive)"
echo "----------------------------------------------------------------"

# --- Validate that the log file exists and is a regular file ---
MAX_RETRIES=3     # Maximum number of times to retry if file is empty
ATTEMPT=0         # Current attempt counter

# do-while style retry loop using a while with a break condition
while true; do
    ATTEMPT=$((ATTEMPT + 1))

    if [ ! -f "$LOGFILE" ]; then
        # File does not exist — no point retrying
        echo "  ERROR: File '$LOGFILE' not found."
        echo ""
        echo "  Common Linux kernel log locations:"
        echo "    /var/log/kern.log    (Ubuntu/Debian)"
        echo "    /var/log/messages    (RHEL/CentOS)"
        echo "    /var/log/syslog      (Ubuntu/Debian general)"
        echo "    journalctl -k        (systemd journal, kernel only)"
        exit 1
    fi

    # Check if file is empty
    if [ ! -s "$LOGFILE" ]; then
        echo "  WARNING: '$LOGFILE' is empty. (Attempt $ATTEMPT of $MAX_RETRIES)"
        if [ "$ATTEMPT" -ge "$MAX_RETRIES" ]; then
            echo "  Maximum retries reached. Exiting."
            exit 1
        fi
        echo "  Retrying in 2 seconds..."
        sleep 2
        # Continue the while loop (retry)
        continue
    fi

    # File exists and is not empty — break out of the retry loop
    break
done

echo "  Scanning..."
echo ""

# --- while read loop: process the log file one line at a time ---
# IFS= preserves leading/trailing whitespace in each line
# -r prevents backslash escaping
while IFS= read -r LINE; do
    # if-then: check if the line contains the keyword (case-insensitive via -i flag)
    if echo "$LINE" | grep -iq "$KEYWORD"; then
        COUNT=$((COUNT + 1))    # Increment counter for each match
    fi
done < "$LOGFILE"    # Redirect file content as input to the while loop

# --- Summary output ---
echo "  Result   : Keyword '$KEYWORD' found $COUNT time(s) in $LOGFILE"
echo ""

# --- Show last 5 matching lines (useful for diagnosing recent events) ---
echo "----------------------------------------------------------------"
echo "  LAST 5 LINES MATCHING '$KEYWORD'"
echo "----------------------------------------------------------------"

# Pipe grep output through tail to get only the most recent matches
MATCHES=$(grep -i "$KEYWORD" "$LOGFILE" | tail -5)

if [ -n "$MATCHES" ]; then
    # Print each matching line with a line prefix for readability
    echo "$MATCHES" | while IFS= read -r MATCH_LINE; do
        echo "  >> $MATCH_LINE"
    done
else
    echo "  No matching lines found."
fi

echo ""
echo "----------------------------------------------------------------"
echo "  TIP: For live Linux kernel logs, try:"
echo "       dmesg | grep -i '$KEYWORD'"
echo "       journalctl -k | grep -i '$KEYWORD'"
echo "================================================================"
