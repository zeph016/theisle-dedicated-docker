# The Isle Dedicated Docker

A lightweight Docker image for running **The Isle EVRIMA Dedicated Server**.

Designed for:

- Docker
- Docker Compose
- Dockge
- TrueNAS SCALE
- Linux

## Features

- Debian 12 base
- SteamCMD included
- Automatic server installation
- Optional automatic updates
- Persistent configuration
- Persistent saves
- Host networking support
- Easy Docker Compose deployment

## Project Status

🚧 Early development

Currently tested on:

- TrueNAS SCALE
- Docker
- Dockge

## Directory Layout

```
server/
config/
logs/
backups/
```

## Requirements

- Docker 24+
- Host networking
- Steam anonymous login
- Linux x86_64

## Ports

| Port | Protocol | Purpose |
|------|----------|---------|
| 7777 | UDP | Game |
| 7778 | UDP | Game |
| 27015 | UDP | Steam Query |
| 10000 | TCP | RCON |

## License

MIT
