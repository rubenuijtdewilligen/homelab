# 102 - dns-server

Network-wide ad blocking using **Pi-Hole** in Docker Compose on LXC 102.

## Overview

- **OS:** Ubuntu 26.04 LTS
- **IP:** `192.168.1.13/24`
- **Ports:** `53/tcp`, `53/udp` (DNS), `80/tcp` (Web-UI / API)

## Preparation: freeing up port 53

To prevent `systemd-resolved` from occupying port 53 on the stub listener:

```bash
mkdir -p /etc/systemd/resolved.conf.d
printf "[Resolve]\nDNSStubListener=no\n" > /etc/systemd/resolved.conf.d/no-stub.conf
cat /etc/systemd/resolved.conf.d/no-stub.conf
systemctl restart systemd-resolved
ss -tulpn | grep :53
getent hosts deb.debian.org || nslookup deb.debian.org
```

Example output for verification:

```
[Resolve]
DNSStubListener=no
2a04:4e42:200::644 debian.map.fastlydns.net deb.debian.org
2a04:4e42:400::644 debian.map.fastlydns.net deb.debian.org
2a04:4e42::644 debian.map.fastlydns.net deb.debian.org
2a04:4e42:600::644 debian.map.fastlydns.net deb.debian.org
```
