---
author: Simon Lucas
date: \<2026-12-13 Sun\>
title: NGINX
---

- [NGINX - How-To Guide](#nginx---how-to-guide)
  - [How install NGINX on a Ubuntu
    server?](#how-install-nginx-on-a-ubuntu-server)
    - [Documentation](#documentation)
  - [How to check the status?](#how-to-check-the-status)
    - [Documentation](#documentation-1)

# NGINX - How-To Guide

- [nginx (wikipedia.org)](https://en.wikipedia.org/wiki/Nginx)
- [nginx.org](https://nginx.org/)
- [nginx (github)](https://github.com/nginx/nginx)

## How install NGINX on a Ubuntu server?

To install the nginx web server on a remote Ubuntu machine [log into the
server](../Shell-Commands/ssh#how-to-ssh-into-a-remote-machine-using-a-key)
and install the package via the [apt command](../linux/apt).

``` bash
sudo apt install nginx -y
```

**Whereby**

- `-y`: option suppresses the confirmation dialog which is useful for
  non-interactive shells.

### Documentation

- [installing nginx (nginx.org)](https://nginx.org/en/docs/install.html)

## How to check the status?

To check the status of the nginx service use the `systemctl` command.

``` bash
systemctl status nginx.service
```

Here is an example output that shows that the service is running.

``` bash
● nginx.service - A high performance web server and a reverse proxy server
     Loaded: loaded (/usr/lib/systemd/system/nginx.service; enabled; preset: enabled)
     Active: active (running) since Thu 2026-12-10 17:25:08 CET; 7min ago
       Docs: man:nginx(8)
    Process: 37681 ExecStartPre=/usr/sbin/nginx -t -q -g daemon on; master_process on; (code=exited, status=0/SUCCESS)
    Process: 37683 ExecStart=/usr/sbin/nginx -g daemon on; master_process on; (code=exited, status=0/SUCCESS)
   Main PID: 37713 (nginx)
      Tasks: 3 (limit: 4491)
     Memory: 2.4M (peak: 5.3M)
        CPU: 27ms
     CGroup: /system.slice/nginx.service
             ├─37713 "nginx: master process /usr/sbin/nginx -g daemon on; master_process on;"
             ├─37715 "nginx: worker process"
             └─37716 "nginx: worker process"
```

### Documentation

- [systemctl Unit Command
  (mankier.com)](https://www.mankier.com/1/systemctl#Commands-Unit_Commands_(Introspection_and_Modification))
