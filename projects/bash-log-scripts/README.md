# Bash Scripting Basics (on-call)

Small Bash scripts built while learning the core building blocks a monitoring /
NOC / on-call engineer uses to automate routine checks and parse logs.

## Building blocks
- Variables: `name="Albert"`; `$name` reads the value.
- Arguments: `$1` = first value passed at launch.
- Conditionals: `if [ "$X" -gt 90 ]; then ... else ... fi`. `-gt` = greater than.
- Pipes: `cmd1 | cmd2` sends cmd1 output into cmd2 (a conveyor).
- Filter lines: `grep "text" file` keeps only matching lines (like SQL WHERE).
- Column extraction: `awk '{print $11}'` prints column 11 of each line.
- Count by group: `sort | uniq -c` groups identical lines and counts them (like SQL GROUP BY + COUNT). sort must come first because uniq only collapses adjacent duplicates.
- Rank: `sort -rn` sorts by number, descending (biggest first).
- Command substitution: `VAR=$(command)` stores a command's output in a variable.

## disk_auto.sh
Reads the real root-filesystem usage and alerts if usage > 90%, else OK. The
logic a monitoring tool (Zabbix/Grafana) runs under the hood for a disk trigger.

    bash disk_auto.sh

## failed_logins.sh
Counts failed SSH logins per source IP to spot a brute-force attack.

    bash failed_logins.sh auth_sample.log

The same hunt in three tools:
- Bash:   grep "Failed password" | awk '{print $11}' | sort | uniq -c | sort -rn
- SQL:    SELECT src_ip, COUNT(*) ... WHERE status='fail' GROUP BY src_ip ORDER BY COUNT(*) DESC
- Splunk: search "Failed password" | stats count by src_ip | sort -count

auth_sample.log is a small sample log (one IP brute-forcing several users, then
one success) used to test the script.
