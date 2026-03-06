# Restore

## Minimal restore path

1. Restore the proxy folders:
   - `/srv/appdata/nginx-proxy/certs`
   - `/srv/appdata/nginx-proxy/vhost.d`
   - `/srv/appdata/nginx-proxy/html`
2. Restore `.env`
3. Start the stack

If you intentionally do not restore the old ACME state, let the companion obtain fresh certificates after DNS / traffic cutover.
