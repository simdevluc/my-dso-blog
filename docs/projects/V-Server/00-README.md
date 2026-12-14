---
author: Simon Lucas
date: \<2026-12-14 Mon\>
title: README
---

- [V-Server Setup](#v-server-setup)
  - [Prerequisites](#prerequisites)
  - [SSH Configuration](#ssh-configuration)
    - [Generate an SSH Key Pair](#generate-an-ssh-key-pair)
    - [Connect to the V-Server via
      password](#connect-to-the-v-server-via-password)
    - [Copy the public key to the
      server](#copy-the-public-key-to-the-server)
    - [Log in via SSH key](#log-in-via-ssh-key)
    - [Disable login via password on the
      server](#disable-login-via-password-on-the-server)
    - [Define an alias for the ssh
      command](#define-an-alias-for-the-ssh-command)
  - [Web Server Configuration](#web-server-configuration)
    - [Install the web server](#install-the-web-server)

# V-Server Setup

This is a documentation for how to set up a virtual server on a cloud
server instance.

The checklist of the project can be found here:

- [Project: V-Server -
  Checklist](https://docs.google.com/document/d/1naCSg9NHPYjdNHpeYESYe5h7Z_pYlT0B-07EITQlOLE/edit?tab=t.0#heading=h.v2ywqne0c4d4)

## Prerequisites

- Local Machine: macOS
- Remote Machine: Ubuntu virtual server

## SSH Configuration

### Generate an SSH Key Pair

To generate a key see the *SSH* guide:

[How to generate a key
pair?](../../knowledge-base/Shell-Commands/00-ssh.md#how-to-generate-a-key-pair)

### Connect to the V-Server via password

First, verify if we can ssh into the server via password. On how to ssh
into a remote machine see the *SSH* guide:

[How to ssh into a remote machine using a
password?](../../knowledge-base/Shell-Commands/ssh#how-to-ssh-into-a-remote-machine-using-a-password)

**Note**: To disconnect from the server use the `logout` or `exit`
command.

### Copy the public key to the server

To follow best practices we don't want to rely on a password when
logging into our remote server. Therefore, we have to copy our public
key to the server under the `~/.ssh/` directory.

You can use the `ssh-copy-id` command for this. See *SSH* Guide:

[How to copy one's public key to a remote
machine?](../../knowledge-base/Shell-Commands/ssh#how-to-copy-ones-public-key-to-a-remote-machine)

### Log in via SSH key

After you copied the public key to the remote server, you should now be
able to ssh into the server without entering the login password. See
*SSH* guide:

[How to ssh into a remote machine using a
key?](../../knowledge-base/Shell-Commands/ssh#how-to-ssh-into-a-remote-machine-using-a-key)

Instead of the login password, you now have to enter the passphrase of
your ssh key. To avoid this, you can add a host configuration. See *SSH*
guide:

[How to ssh into a remote machine using a host
configuration?](../../knowledge-base/Shell-Commands/ssh#how-to-ssh-into-a-remote-machine-using-a-host-configuration)

### Disable login via password on the server

❗Please, verify your login via ssh key, before disabling the password
option on your remote machine.

To disable password authentication see *SSH* guide:

[How to disable password login on your remote
machine?](../../knowledge-base/Shell-Commands/ssh#how-to-disable-password-login-on-your-remote-machine)

To verify that login via password is no longer supported see *SSH*
guide:

[How to verify that password authentication is
disabled?](../../knowledge-base/Shell-Commands/ssh#how-to-verify-that-password-authentication-is-disabled)

### Define an alias for the ssh command

We can save some typing by creating an alias for our ssh command. See
the *alias* guide:

[How to define an
alias?](../../knowledge-base/Shell-Commands/alias#how-to-define-an-alias)

## Web Server Configuration

In our example we use [nginx](https://nginx.org/) as our web server. If
you are new to nginx, I recommend to read their [Beginner’s
Guide](https://nginx.org/en/docs/beginners_guide.html), first.

### Install the web server

To install the nginx web server see the *NGINX* guide:

[How install NGINX on a Ubuntu
server?](../../knowledge-base/Web-Servers/nginx#how-install-nginx-on-a-ubuntu-server)

#### Check the status of the nginx server

Use `systemctl` to check the status of the nginx service. See the
*NGINX* guide:

[How to check the
status?](../../knowledge-base/Web-Servers/nginx#how-to-check-the-status)

Open the address of your server in a browser to verify that the default
nginx site is served.
