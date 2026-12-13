---
author: Simon Lucas
date: \<2026-12-13 Sun\>
title: Alias
---

- [Alias Command - How-To Guide](#alias-command---how-to-guide)
  - [How to define an alias?](#how-to-define-an-alias)
    - [Documentation](#documentation)

# Alias Command - How-To Guide

## How to define an alias?

To define an alias use this syntax `alias [alias-name[=string]...]`.
Here is an example for an SSH command

``` conf
alias ssh-remote="ssh user@remote"
```

After `sourcing` the file where your alias has been defined, the shell
will substitute `ssh-remote` with `ssh user@remote` when entering
*ssh-remote* in the terminal. Instead of sourcing, you can also just
re-start the terminal.

Depending on your shell, you define aliases in a file like:

- `~/.zprofile`
- `~/.zshrc`
- `~/.bash_profile`
- `~/.bashrc`
- `~/.config/aliases/aliases`

You should read the manual of your shell to figure out the best location
for your aliases.

### Documentation

- [alias (mankier.com)](https://www.mankier.com/1p/alias)
