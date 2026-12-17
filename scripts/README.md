# Scripts

Small Bash scripts from my DevOps learning.

## health-check.sh
A health check for a Linux web server running Nginx.

### What it checks
- Hostname and time
- Disk usage of `/`
- Whether the `nginx` service is active (`systemctl is-active`)
- Whether the website answers with HTTP 200 (`curl`)

### How to run
```bash
chmod +x health-check.sh
./health-check.sh
echo $?   # 0 = healthy, 1 = unhealthy
```

### Example output
```
=== Health check ===
Host:...
Disk used:...
Nginx: running
Website: OK (200)
RESULT: HEALTHY
```