# Linux <!-- omit in toc -->

Here is a list of apps that are currently installed on the server.

## Table of Contents <!-- omit in toc -->

- [Package Management](#package-management)
  - [apt](#apt)
  - [homebrew](#homebrew)
- [Shell](#shell)
- [Version Control System (VCS)](#version-control-system-vcs)
- [Security](#security)
- [Languages](#languages)
- [Orchestration](#orchestration)
  - [Docker](#docker)
  - [Infrastructure-as-Code (IaC)](#infrastructure-as-code-iac)
  - [Cloud](#cloud)

## Package Management

### apt

- **Monitoring**
  - [htop](https://github.com/htop-dev/htop) - interactive process viewer. `C/C++`
  - [smartmontools](https://github.com/smartmontools/smartmontools)
- **Security**
  - [argon2](https://github.com/P-H-C/phc-winner-argon2)
  - [pwgen](https://linux.die.net/man/1/pwgen) - random password generator.
  - [wireguard](https://github.com/WireGuard/wireguard-linux)
- **System**
  - [lm-sensors](https://github.com/lm-sensors/lm-sensors)
  - [nvme-cli](https://github.com/linux-nvme/nvme-cli)
- **Other**
  - [vim](https://github.com/vim/vim)

### homebrew

[homebrew](https://github.com/Homebrew/brew) - the missing package manager for Linux. `Ruby`

- **Log Analysis**
  - [gonzo](https://github.com/control-theory/gonzo) - TUI log analysis tool. `Go`
  - [lnav](https://github.com/tstack/lnav) - log file navigator. `C/C++`
- **Modern Replacements**
  - [dua](https://github.com/Byron/dua-cli) - du, view disk space usage and delete unwanted data. `Rust`
  - [procs](https://github.com/dalance/procs) - [ps](https://linux.die.net/man/1/ps), with better sorting, tree support, and more. `Rust`
- **Orchestration - Docker**
  - [lazydocker](https://github.com/jesseduffield/lazydocker) - lazier way to manage everything Docker. `Go`
- **Monitoring**
  - [btop](https://github.com/aristocratos/btop) - monitor of resources. `C/C++`
  - [fastfetch](https://github.com/fastfetch-cli/fastfetch) - feature-rich and performance oriented, neofetch like system information tool. `C`
  - [gping](https://github.com/orf/gping) - TUI for ping. `Rust`
- **Search**
  - [fzf](https://github.com/junegunn/fzf) - CLI fuzzy finder. `Go`
  - [grex](https://github.com/pemistahl/grex) - command-line tool and library with Python bindings for generating regular expressions from user-provided test cases. `Rust`
- **Other**
  - [tldr](https://github.com/tldr-pages/tlrc) - tldr client. `Rust`
  - [yq](https://github.com/mikefarah/yq) - command-line YAML, JSON, XML, CSV, TOML and properties processor. `Go`

## Shell

- [eza](https://github.com/eza-community/eza) - [ls](https://linux.die.net/man/1/ls), with icons, git integration, tree mode, and more. `Rust`
- [zoxide](https://github.com/ajeetdsouza/zoxide) - [cd](https://linux.die.net/man/1/cd), with recent directories,and more. `Rust`

## Version Control System (VCS)

[Git](https://git-scm.com) - fast, scalable, distributed revision control system.

- Formulas
  - [lazygit](https://github.com/jesseduffield/lazygit) - simple TUI for git commands. `Go`

## Security

- [Bitwarden CLI](https://bitwarden.com/help/cli)
- [Doppler](https://github.com/DopplerHQ/cli)

## Languages

Python

## Orchestration

### Docker

- Packages
  - [docker](https://github.com/docker)

### Infrastructure-as-Code (IaC)

- [Terraform](https://github.com/hashicorp/terraform) - safely and predictably create, change, and improve infrastructure. `Go`

### Cloud

- [AWS CLI](https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html)
