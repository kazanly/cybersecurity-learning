# itsm-tickets

ITSM (IT Service Management) basics for a support / NOC / helpdesk role, plus an
example of a well-written incident ticket.

## Incident vs Service Request
- Incident: something is broken / a service is degraded ("CRM returns error 500",
  "printer down"). Goal: restore service fast.
- Service Request: a routine ask, nothing broken ("create a mailbox", "grant folder
  access", "install software"). Goal: fulfil per process.

## Priority = Impact x Urgency
- Impact: how many people / how critical (one user vs whole department).
- Urgency: how fast a fix is needed.
- Levels: P1 (critical, everything down) -> P4 (low, cosmetic).

## SLA (Service Level Agreement)
Agreed response and resolution times per priority (e.g. P1: respond 15 min, resolve 4h).
Missing a deadline is an SLA breach. On-call watches the SLA timers.

## Escalation
- L1: first line - common issues by playbook (reset password, reboot, check the obvious).
- L2: deeper (config, logs, administration).
- L3: experts / development / vendor.
Escalate when it is beyond your access/skill, or the SLA is about to breach.

## Anatomy of a good ticket
Title (what + where) - Priority - Description (who/when; do others work?) -
Steps to reproduce (1,2,3) - Expected vs Actual - Environment (OS/browser/version) -
Impact. A clear ticket is resolved on the first pass; "it doesn't work" causes ping-pong.
See incident-example.md.
