# Linux Host Triage

A small Bash script and playbook for the first-response checks a monitoring /
NOC / on-call (L1-L2) engineer runs when a host is reported "slow", "down" or
"not responding". The goal is to go from a vague alert to a concrete diagnosis
in under two minutes.

## The script

`triage.sh` prints one health snapshot of the host:

| Section | Question it answers | Command used |
|---|---|---|
| HOST | Which machine, which kernel, how long up? | `hostname`, `uname -a`, `uptime` |
| DISK | Is a filesystem close to 100% full? | `df -h` (watch `Use%`) |
| MEMORY | Is there RAM left? | `free -h` (read `available`) |
| TOP CPU | What is burning the processor? | `ps --sort=-%cpu` |
| TOP MEMORY | What is eating RAM? | `ps --sort=-%mem` |
| FAILED SERVICES | Which services are broken now? | `systemctl --failed` |

Run it:

    bash triage.sh

## Managing a service (systemd)

    systemctl status ssh        # active (running) or inactive (dead)?
    sudo systemctl restart ssh  # fixes a stuck service ~80% of the time

`Active` = runs now. `enabled`/`disabled` = starts after reboot. Independent.

## Case study: a service that will not start

A real incident reproduced and fixed by hand on this host.

1. A bad line was added to the SSH config, so the service failed to start.
2. The journal gave the exact cause - file, line number and the bad option:

       sudo journalctl -u ssh -n 20 --no-pager
       # /etc/ssh/sshd_config: line 125: Bad configuration option: ThisIsBroken

   (Logs need `sudo`. `No entries` from a service that was running means
   "not enough permissions", not "no logs".)
3. The bad line was removed and the service verified back up:

       sudo sed -i '/ThisIsBroken/d' /etc/ssh/sshd_config
       sudo systemctl restart ssh
       systemctl status ssh        # Active: active (running)

Incident cycle: detect -> investigate (journalctl) -> fix -> verify.
