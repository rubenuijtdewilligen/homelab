# 107 - nextcloud

## Maintenance Notes

- Run expensive mimetype migrations once after major upgrades if prompted:
  ```bash
  php /var/www/html/occ maintenance:repair --include-expensive
  ```
- Ensure `remoteip` is enabled in Apache (`RemoteIPHeader X-Forwarded-For`)
