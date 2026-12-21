# Ansible setup

Sets up zsh, tmux and Neovim from this repo on Debian/Ubuntu, and WezTerm on
desktops. Running it again only changes what is missing.

## This machine

```bash
curl -fsSL https://raw.githubusercontent.com/JackBjerregaard/dotfiles-WezTerm/main/ansible/bootstrap.sh | bash
# or, with WezTerm, the Nerd Font, clipboard tools and .NET:
curl -fsSL https://raw.githubusercontent.com/JackBjerregaard/dotfiles-WezTerm/main/ansible/bootstrap.sh | bash -s -- --desktop
```

It installs `ansible-core`, clones this repo to `~/.dotfiles`, and asks for
your sudo password once.

## Other servers, from your laptop

```bash
cd ~/.dotfiles/ansible
cp inventory.example.yml inventory.yml     # gitignored; add your hosts
ansible-playbook site.yml --ask-become-pass                 # every host
ansible-playbook site.yml -K --limit myserver               # one host
ansible-playbook site.yml -K --tags neovim                  # one part
ansible-playbook site.yml --skip-tags system                # no sudo needed
```

Hosts in `servers` get the headless setup; hosts in `workstations` also get
the desktop bits. Override any variable per host in the inventory.

## What it does

| Role | Installs |
| --- | --- |
| `base` | apt packages, `en_US.UTF-8` locale, zsh as login shell, `fd`/`bat` names |
| `desktop` | WezTerm (official apt repo), JetBrainsMono Nerd Font, xclip, wl-clipboard |
| `dotfiles` | clones this repo, stows `zsh`, `tmux` (and `wezterm` on desktops) |
| `zsh` | Oh My Zsh, Powerlevel10k, zsh-vi-mode |
| `tmux` | TPM and the plugins in `.tmux.conf` |
| `toolchains` | npm globals into `~/.npm-global`, GOPATH in `~/.local/share/go` |
| `neovim` | Neovim release, the config, pinned plugins, Mason servers and tools, parsers, OmniSharp |
| `verify` | starts zsh, tmux, WezTerm and Neovim and fails if something is broken |

Tasks needing root are tagged `system`. Files you already have that stow
would replace are moved to `*.pre-dotfiles` first. Repos already cloned are
never pulled, so local changes are safe.

## Variables

Set in `group_vars/all.yml` (server defaults) and `group_vars/workstations.yml`.

| Variable | Default | Notes |
| --- | --- | --- |
| `desktop` | `false` | `true` on workstations |
| `toolchain_go` | `true` | Go SDK, gopls and the Go formatters |
| `toolchain_dotnet` | `false` | .NET SDK, OmniSharp, fsautocomplete (~1 GB) |
| `nvim_version` | `v0.13.0` | Neovim release tag |
| `dotfiles_version`, `nvim_config_version` | `main` | branch to clone |

Without .NET, Mason will report `csharpier`, `fantomas`, `omnisharp` and
`fsautocomplete` as failing when Neovim starts; the rest works.

## Known workarounds

- **Neovim**: apt's version is too old, so the official release is used.
- **OmniSharp**: Mason's registry points at a 2.0.0 download that does not
  exist, so it is installed from the GitHub release into `~/.local/opt`.
- **lazy.nvim** installs its newest commit on first start; the playbook pins it
  back to `lazy-lock.json` so the config repo stays clean.
- **zsh plugins**: the zshrc uses Arch paths; they are symlinked to Ubuntu's.
