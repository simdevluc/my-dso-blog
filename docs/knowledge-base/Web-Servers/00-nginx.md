---
author: Simon Lucas
date: \<2026-12-13 Sun\>
title: NGINX
---

- [NGINX - How-To Guide](#nginx---how-to-guide)
  - [How install NGINX on a Ubuntu
    server?](#how-install-nginx-on-a-ubuntu-server)
    - [Documentation](#documentation)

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

