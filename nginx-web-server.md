# Nginx Web Server on AWS EC2

## What I built
A Linux web server on AWS EC2 (Ubuntu 24.04, t3.micro, Stockholm) running Nginx, reachable only from my IP.

## Steps
1. Launched the instance, key pair `.pem`, security group: SSH and HTTP from my IP only.
2. Connected: `ssh -i ~/.ssh/<key>.pem ubuntu@<public-ip>` (key set to `chmod 400`)
3. Updated the system: `sudo apt update && sudo apt upgrade -y`
4. Installed Nginx: `sudo apt install nginx -y`
5. Managed the service: `systemctl status|stop|start|restart|reload|enable nginx`
6. Edited the page in `/var/www/html`, tested the config with `sudo nginx -t`, reloaded.
7. Read the logs: `journalctl -u nginx`, `/var/log/nginx/access.log`