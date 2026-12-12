---
author: Simon Lucas
date: \<2026-12-12 Sat\>
title: SSH Command
---

- [SSH Command - How-To Guide](#ssh-command---how-to-guide)
  - [ssh-keygen command](#ssh-keygen-command)
    - [How to generate a key pair?](#how-to-generate-a-key-pair)

# SSH Command - How-To Guide

## ssh-keygen command

### How to generate a key pair?

This command will generate an SSH key pair of type
[ed25519](https://en.wikipedia.org/wiki/EdDSA#Ed25519) using the
*ssh-keygen* command and stores it under the `~/.ssh/` directory.

For a 'passphraseless' key used for a server, just hit the RET key when
prompted for the passphrase. In general it is highly recommended to
create a passphrase.

``` bash
ssh-keygen -t ed25519 -C "<user>@$(hostname)" -f ~/.ssh/id_ed25519
```

You can provide a passphrase directly with the `-N` argument. This is
useful when dealing with [non-interactive
shells](https://www.gnu.org/software/bash/manual/html_node/What-is-a-shell_003f.html).

``` bash
ssh-keygen -t ed25519 -C <comment> -f <file> -N <passphrase>
```

**Documentation**:

- [ssh-keygen
  (man7.org)](https://man7.org/linux/man-pages/man1/ssh-keygen.1.html)
