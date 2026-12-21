# 107 - nextcloud

## Maintenance Notes

- Run expensive mimetype migrations once after major upgrades if prompted:
  ```bash
  php /var/www/html/occ maintenance:repair --include-expensive
  ```
- Ensure `remoteip` is enabled in Apache (`RemoteIPHeader X-Forwarded-For`)

## Cronjob for database dump

Add to `crontab -e`:

```
50 2 * * * /opt/homelab/107-nextcloud/scripts/dump-nextcloud-db.sh >/dev/null 2>&1
```
