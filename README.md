# 🏡 Homelab

This repository contains an overview and the configurations for my server running Proxmox.

## Containers overview

| ID  | Hostname                                        | Storage     | IP           | Ports           | Status  |
| :-- | :---------------------------------------------- | :---------- | :----------- | :-------------- | :------ |
| 101 | [clarisoft-key](./101-clarisoft-key/)           | local-lvm   | 192.168.1.19 | 7575            | Active  |
| 102 | dns-server                                      | pve         | 192.168.1.13 | 53, 80          | Planned |
| 103 | [wireguard](./103-wireguard/)                   | local-lvm   | 192.168.1.7  | UDP 51820       | Active  |
| 104 | [minecraft](./104-minecraft/)                   | local-lvm   | 192.168.1.20 | TCP 25565       | Active  |
| 105 | [reverse-proxy](./105-reverse-proxy/)           | pve         | 192.168.1.12 | 80, 443         | Active  |
| 106 | [general-apps](./106-general-apps/)             | data-ssd-01 | 192.168.1.16 | ...             | Active  |
| 107 | [nextcloud](./107-nextcloud/)                   | data-ssd-01 | 192.168.1.14 | 8080            | Active  |
| 108 | media-stack                                     | data-ssd-01 | 192.168.1.15 | 8096, 8989, ... | Planned |
| 109 | [rutech-photobooths](./109-rutech-photobooths/) | pve         | 192.168.1.18 | 3000            | Active  |
