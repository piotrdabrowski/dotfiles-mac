# dotfiles-mac

Personal macOS shell and git configuration, version-controlled so it can be
restored or updated from anywhere.

## What's in here

| Path                   | Linked to              | Purpose                          |
|------------------------|------------------------|----------------------------------|
| `zsh/.zshrc`           | `~/.zshrc`             | Interactive zsh config (oh-my-zsh, PATH, aliases) |
| `zsh/.zprofile`        | `~/.zprofile`          | Login shell: Homebrew env, SSH key, loads `~/.secrets` |
| `git/.gitconfig`       | `~/.gitconfig`         | Git user and push defaults       |
| `git/git-ignore-global`| `~/.config/git/ignore` | Global gitignore                 |

## Install on a new machine

```sh
git clone git@github.com:piotrdabrowski/dotfiles-mac.git ~/dotfiles-mac
cd ~/dotfiles-mac
./install.sh            # creates symlinks, backs up any existing files to *.bak
```

Preview without changing anything:

```sh
./install.sh --dry
```

## Secrets

API keys and other secrets are **not** stored in this repo. They live in
`~/.secrets`, which `~/.zprofile` sources at login. Set it up once:

```sh
cp .secrets.example ~/.secrets
chmod 600 ~/.secrets
# then edit ~/.secrets and paste your real keys
```

## Updating

Files in `~` are symlinks into this repo, so editing the live config edits the
repo directly:

```sh
cd ~/dotfiles-mac
git add -A && git commit -m "Update zshrc" && git push
```
