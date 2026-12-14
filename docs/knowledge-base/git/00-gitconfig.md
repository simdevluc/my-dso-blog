---
author: Simon Lucas
date: \<2026-12-13 Sun\>
title: gitconfig
---

- [gitconfig - How-To Guide](#gitconfig---how-to-guide)
  - [How to add a global gitconfig?](#how-to-add-a-global-gitconfig)
    - [Documentation](#documentation)

# gitconfig - How-To Guide

## How to add a global gitconfig?

A global `gitconfig` allows you to set variables like *user.name* and
*user.email* at a global scope which can be overridden in projects via a
local gitconfig file.

Here is script that creates a simple `.gitconfig` file in the user's
home directory.

``` bash
# changing into the home directory
cd ~/

# creating the config file
touch .gitconfig

# writing a simple configuration to .gitconfig
cat > .gitconfig << 'EOF'
[user]
    name = <name>
    email = <email>
[init]
    defaultBranch = main
EOF

# printing the config
cat .gitconfig
```

To check your global git configuration run:

``` bash
git config --list
```

To see all available variables run:

``` bash
git help --config
```

### Documentation

- [git-config (mankier.com)](https://www.mankier.com/1/git-config)
