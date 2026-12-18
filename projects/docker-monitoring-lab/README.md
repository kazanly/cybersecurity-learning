# docker-monitoring-lab

A monitoring stack run with Docker Compose:
node-exporter (collects host metrics) -> Prometheus (scrapes & stores) -> Grafana (dashboards).

## Stack
- node-exporter: host metrics on :9100
- prometheus: scrapes node-exporter every 5s, serves on :9090
- grafana: dashboards on :3000

## Run
    docker-compose up -d

Then open Grafana at http://localhost:3000 (admin/admin):
1. Add a Prometheus data source, URL http://prometheus:9090
   (service name on the compose network, not localhost).
2. Import dashboard ID 1860 (Node Exporter Full).

## Incident demo (monitoring in action)
    yes > /dev/null &      # pin a CPU core
Grafana "CPU Busy" climbs. Find the culprit on the host with top (process: yes), then stop it:
    kill %1
Grafana recovers. Full loop: Grafana (spike) -> top (culprit) -> kill -> recovery.

## Teardown
    docker-compose down
