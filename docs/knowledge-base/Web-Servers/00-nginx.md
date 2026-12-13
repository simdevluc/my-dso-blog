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
  - [How to enable/disable pages?](#how-to-enabledisable-pages)
    - [Documentation](#documentation-2)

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

## How to enable/disable pages?

NGINX uses the *sites-enabled* and *sites-available* pattern to toggle
specific pages on and off. This is a common pattern under Ubuntu servers
and originated in Debian servers.

The idea is, that the actual server configuration of the pages are
stored under the *sites-available* directory. You then enable pages by
adding symbolic links inside the *sites-enabled* directory for each page
you want to enable. Removing a link automatically disables the page. No
need to rename or delete a page to toggle it off. To learn more about
the *sites-enabled* and *sites-available* pattern read this useful blog
article:

- [The Nginx sites-available/sites-enabled Split Is a Debian Convention
  (by
  stultus)](https://stultus.in/notes/nginx-sites-available-vs-enabled/)

For instance, if you have an HTML page stored under
`/var/www/alternatives` called *alternate-index.html* you would create
the server configuration for the *alternatives* pages under the
*sites-available* directory and create a symbolic link inside the
*sites-enabled* directory to enable it.

Here is an example server configuration for *alternatives*. You store
this under `/etc/nginx/sites-available/alternatives`

``` conf
server {
       listen 8081;
       listen [::]:8081;

       root /var/www/alternatives;
       index alternate-index.html;

       location / {
                try_files $uri $uri/ =404;
       }
}
```

**Note**:

- Two *listen* directives. one for IPv4 and the other one for IPv6.

- When open the `nginx.conf` file, you can see that the contents of the
  *sites-enabled* is included inside the `html` context.

  `include /etc/nginx/sites-enabled/*;`

**To create the symbolic link run:**

``` bash
sudo ln -s /etc/nginx/sites-available/alternatives /etc/nginx/sites-enabled/alternatives
```

Whenever, you make changes to the sites you have to reload the nginx
service. Run:

``` bash
sudo systemctl reload nginx.service
```

Your alternative start page should now be accessible under
*\<server-ip\>:8081*.

### Documentation

- [http server directive
  (nginx.org)](https://nginx.org/en/docs/http/ngx_http_core_module.html#server)
- [listen directive
  (nginx.org)](https://nginx.org/en/docs/http/ngx_http_core_module.html#listen)
- [location directive
  (nginx.org)](https://nginx.org/en/docs/http/ngx_http_core_module.html#location)
- [try files directive
  (nginx.org)](https://nginx.org/en/docs/http/ngx_http_core_module.html#try_files)
