# Bash Scripting Basics (on-call)

Small Bash scripts built while learning the core building blocks a monitoring /
NOC / on-call engineer uses to automate routine checks.

## Building blocks
- Variables: `name="Albert"`; `$name` reads the value.
- Arguments: `$1` = first value passed at launch (`bash hello.sh Albert`).
- Conditionals: `if [ "$X" -gt 90 ]; then ... else ... fi`. `-gt` = greater than.
- Pipes: `cmd1 | cmd2` sends cmd1 output into cmd2 (a conveyor).
- Column extraction: `awk 'NR==2 {print $5}'` prints column 5 of row 2.
- Delete chars: `tr -d '%'` removes the % sign.
- Command substitution: `VAR=$(command)` stores a command's output in a variable.

## disk_auto.sh
Reads the real root-filesystem usage and decides on its own: captures `Use%`
from `df` into a number, alerts if usage > 90%, otherwise reports OK. This is
the logic a monitoring tool (Zabbix/Grafana) runs under the hood for a disk trigger.

Run:

    bash disk_auto.sh
