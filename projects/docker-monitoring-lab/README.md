# Docker & Compose (on-call)

Notes and examples from learning Docker to run and manage containerized services.

## Image vs container
- Image = a template on the shelf (e.g. nginx). Pulled from Docker Hub.
- Container = a running instance of an image. One image -> many containers.

## Core commands (mirror systemctl for services)
| Task | Docker |
|---|---|
| List running | docker ps |
| List all (incl stopped) | docker ps -a |
| Run detached, named, port-mapped | docker run -d --name web -p 8080:80 nginx |
| Logs (who/why) | docker logs <name> |
| Restart / stop | docker restart <name> / docker stop <name> |
| Remove container | docker rm <name> (-f to force) |
| List images | docker images |

Port mapping `-p 8080:80` = host port 8080 -> container port 80.

## docker-compose.yml
Declares services in one file and brings them up together:

    docker-compose up -d     # create + start the whole stack (and a private network)
    docker-compose down      # stop + remove containers and network

The nginx example here is one container, but declared and reproducible.
A multi-service monitoring stack (Zabbix + Grafana) will be added next.
