---
author: Simon Lucas
date: \<2026-12-13 Sun\>
title: apt
---

- [apt - How-To Guide](#apt---how-to-guide)
  - [How to install packages?](#how-to-install-packages)
    - [Documentation](#documentation)
    - [Ubuntu Guide](#ubuntu-guide)
  - [How to upgrade packages?](#how-to-upgrade-packages)
    - [Documentation](#documentation-1)
    - [Ubuntu Guide](#ubuntu-guide-1)

# apt - How-To Guide

APT is the [package
manager](https://en.wikipedia.org/wiki/Package_manager) of
[Debian](https://www.debian.org/) and some other Linux distributions
like [Ubuntu](https://ubuntu.com/). To read more APT read:

- [AptCLI (wiki.debian.org)](https://wiki.debian.org/AptCLI)
- [APT (wikipedia.org)](https://en.wikipedia.org/wiki/APT_(software))
- [Package management
  (ubuntu.com)](https://ubuntu.com/server/docs/how-to/software/package-management/)

## How to install packages?

Before installing new packages it is a good practice to update the
package index, first. See:

[How to upgrade packages?](#how-to-upgrade-packages)

After upgrading the package index use this command to install new
packages:

``` bash
sudo apt install <package>
```

### Documentation

- [apt install
  (mankier.com)](https://www.mankier.com/8/apt-get#Description-install)

### Ubuntu Guide

- [Install a package
  (ubuntu)](https://ubuntu.com/server/docs/how-to/software/package-management/#install-a-package)

## How to upgrade packages?

To upgrade packages we need to update the package index, first, by
running:

``` bash
sudo apt update
```

To list the upgradable packages run:

``` bash
sudo apt list --upgradable
```

To upgrade the packages run:

``` bash
sudo apt upgrade
```

### Documentation

- [apt update
  (mankier.com)](https://www.mankier.com/8/apt-get#Description-update)
- [apt list (mankier.com)](https://www.mankier.com/8/apt)
- [apt upgrade
  (mankier.com)](https://www.mankier.com/8/apt-get#Description-upgrade)

### Ubuntu Guide

- [Update the package index
  (ubuntu)](https://ubuntu.com/server/docs/how-to/software/package-management/#update-the-package-index)
