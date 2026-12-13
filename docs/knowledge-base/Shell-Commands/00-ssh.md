---
author: Simon Lucas
date: \<2026-12-12 Sat\>
title: SSH
---

- [SSH Command - How-To Guide](#ssh-command---how-to-guide)
  - [ssh command](#ssh-command)
    - [How to ssh into a remote machine using a
      key?](#how-to-ssh-into-a-remote-machine-using-a-key)
      - [Documentation](#documentation)
    - [How to ssh into a remote machine using a
      password?](#how-to-ssh-into-a-remote-machine-using-a-password)
      - [Documentation](#documentation-1)
    - [How to verify an SSH key?](#how-to-verify-an-ssh-key)
      - [Documentation](#documentation-2)
    - [How to verify that password authentication is
      disabled?](#how-to-verify-that-password-authentication-is-disabled)
      - [Documentation](#documentation-3)
  - [ssh-copy-id](#ssh-copy-id)
    - [How to copy one's public key to a remote
      machine?](#how-to-copy-ones-public-key-to-a-remote-machine)
      - [Documentation](#documentation-4)
  - [ssh-keygen command](#ssh-keygen-command)
    - [How to generate a key pair?](#how-to-generate-a-key-pair)
      - [Documentation](#documentation-5)
      - [Script](#script)
  - [ssh config](#ssh-config)
    - [How to ssh into a remote machine using a host
      configuration?](#how-to-ssh-into-a-remote-machine-using-a-host-configuration)
      - [Documentation](#documentation-6)
    - [How to disable password login on your remote
      machine?](#how-to-disable-password-login-on-your-remote-machine)
      - [Documentation](#documentation-7)

# SSH Command - How-To Guide

## ssh command

### How to ssh into a remote machine using a key?

Run this ssh command in your terminal and enter the passphrase of your
private key when prompted.

``` bash
ssh -i ~/.ssh/<public-key>.pub <user>@<host>
```

**Whereby**:

- **user**: The username you use to log into the remote machine.
- **host**: The IP address of the remote machine.

**Note**: From the user's point of you haven't really gained anything.
Instead of the login password, you now have to enter the passphrase of
your key. You can automate the passphrase retrieval by using a host
configuration. Here is a small guide:

- [How to ssh into a remote machine using a host
  configuration?](#how-to-ssh-into-a-remote-machine-using-a-host-configuration)

#### Documentation

- [ssh (man7.org)](https://man7.org/linux/man-pages/man1/ssh.1.html)

### How to ssh into a remote machine using a password?

Run this ssh command in your terminal and enter your password when
prompted for.

``` bash
ssh <user>@<host>
```

**Whereby**:

- **user**: The username you use to log into the remote machine.
- **host**: The IP address of the remote machine.

#### Documentation

- [ssh (man7.org)](https://man7.org/linux/man-pages/man1/ssh.1.html)

### How to verify an SSH key?

To verify your SSH key against a service that does not provide an
interactive shell (e.g. github, gitlab, etc.), you can use the
`-T Disable pseudo-terminal allocation` option.

Here is guide by github.com that you can follow.

- [Testing your SSH
  connection](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/testing-your-ssh-connection)

#### Documentation

- [ssh -T (mankier.com)](https://www.mankier.com/1/ssh#-T)

### How to verify that password authentication is disabled?

Use the `-o` option argument to disable public key authentication when
using the SSH command to connect to a remote machine.

``` bash
ssh -o PubkeyAuthentication=no <user@host>
```

If password authentication is disabled you'll see a "*Permission denied
(publickey)*" message.

#### Documentation

- [ssh (man7.org)](https://man7.org/linux/man-pages/man1/ssh.1.html)

## ssh-copy-id

### How to copy one's public key to a remote machine?

Use the `ssh-copy-id` command for this.

``` bash
ssh-copy-id -i ~/.ssh/<public-key>.pub <user>@<host>/home/<user>/.ssh/
```

This will add your public key to the `~/.ssh/authorized_keys` file of
the server.

You can verify the key by opening the `authorized_keys` file on the
remote server.

``` bash
ssh <user>@<host>

cat ~/.ssh/authorized_keys
```

You can recognize your key by the *comment* that you provided when you
created the ssh key via the `ssh-keygen` command.

#### Documentation

- [ssh-copy
  (man7.org)](https://man7.org/linux/man-pages/man1/ssh-copy-id.1.html)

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

#### Documentation

- [ssh-keygen
  (man7.org)](https://man7.org/linux/man-pages/man1/ssh-keygen.1.html)

#### Script

Here is a complete bash script that uses
[motus](https://github.com/oleiade/motus) to generate a memorable
passphrase. The passphrase is directly copied to the pasteboard. So make
sure to save it somewhere safe.

``` bash
passphrase=$(motus memorable --words 7 --separator "hyphen")
comment="${user}@$(hostname)"
file="${ssh_dir}/id_ed25519_${name}"

if [[ -e $file ]]; then
    echo "❗A key at this path '$file' already exists. Exiting the programm."
    exit 0
fi

ssh-keygen -t ed25519 -C "$comment" -f "$file" -N "$passphrase"

# copying the passphrase to the pasteboard to paste the passphrase somewhere safe.
pbcopy < "$passphrase"
```

**Note**:

- Don't forget to replace `user`, `ssh_dir` and `name` with your values
  or variables.
- `pbcopy` is only available under macOs.

## ssh config

### How to ssh into a remote machine using a host configuration?

Using a *host* configuration has the advantage that it resolves the
*user@host* for you. Also, it supports automatic storing and retrieving
of the passphrase to the macOS *Keychain.app* when using the
`UseKeychain` option. Meaning, you no longer have to enter your
passphrase when logging in.

Here is an example host configuration which you can add to your
`~/.ssh/config` file.

``` conf
Host *
     UseKeychain yes
     AddKeysToAgent yes
     IdentitiesOnly yes

Host <host>
     User <user>
     HostName <hostname>
     IdentityFile ~/.ssh/<private-key>
```

**Whereby**:

- **Host**: An arbitrary name to identify the host configuration.
- **User**: The login username.
- **HostName**: The real address of the remote machine, e.g. an IP
  address.
- **IdentityFile**: The path to the private key.

You can now ssh into the remote machine by simply entering:

``` bash
ssh <host>
```

#### Documentation

- [ssh config
  (man7.org)](https://man7.org/linux/man-pages/man5/ssh_config.5.html)

### How to disable password login on your remote machine?

❗Before disabling password login on your remote machine, make sure your
login via an SSH key works. See:

[How to ssh into a remote machine using a
key?](#how-to-ssh-into-a-remote-machine-using-a-key)

To disable password authentication on a remote machine, you have to
disable the `PasswordAuthentication` flag in the `ssh_config` file.

SSH into your remote machine and run this command to open the
`ssh_config` file.

``` bash
sudo vi /etc/ssh/ssh_config
```

Look for the `PasswordAuthentication` flag and set it to `no`. Comment
the line out if needed.

``` conf
PasswordAuthentication no
```

Restart the SSH service for the change to take effect.

``` bash
sudo systemctl restart ssh.service
```

To verify that password authentication is no longer supported see:

[How to verify that password authentication is
disabled?](#how-to-verify-that-password-authentication-is-disabled)

#### Documentation

- [ssh config
  (man7.org)](https://man7.org/linux/man-pages/man5/ssh_config.5.html)
- [systemctl
  (man7.org)](https://man7.org/linux/man-pages/man1/systemctl.1.html)
