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
