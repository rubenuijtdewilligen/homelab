# 104 - minecraft (Paper MC)

This LXC runs one Minecraft server using Paper MC.

## Specifications

- **OS:** Ubuntu 22.04.5 LTS
- **IP:** `192.168.1.20/24`
- **Resources:** 6 CPU, 6144 MB RAM, 20 GB disk (`local-lvm`)
- **Port:** TCP `25565`

## Architecture

- Runs native without Docker from `/root/minecraft`
- Started in a `screen`-session:

  ```bash
  screen -S minecraft java -Xms2G -Xmx4G -jar server.jar nogui
  ```

## Management

```bash
screen -r minecraft
```
