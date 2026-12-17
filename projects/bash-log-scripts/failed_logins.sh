#!/bin/bash
# Count failed SSH logins per source IP (brute-force hunt).
# Usage: bash failed_logins.sh <logfile>
grep "Failed password" "$1" | awk '{print $11}' | sort | uniq -c | sort -rn
