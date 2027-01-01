# Dotfiles

[chezmoi](https://www.chezmoi.io/) manages regular files, not links. `home/` is the source root. macOS and Linux get all user configs, even for applications not installed yet. Native Windows gets Atuin, Git, Starship, mise, Zed, Fastfetch, tealdeer and a PowerShell 7 console profile. Use the [installers](https://github.com/petrmiko/install-scripts) for packages and Fedora's system-wide DNF settings.

## Setup

Migrate any existing Stow links **before** switching branches or pulling the new layout. Otherwise, with Git and chezmoi installed:

```sh
chezmoi init https://github.com/petrmiko/dotfiles.git
chezmoi diff
chezmoi apply --less-interactive
```

To test the migration branch, add `--branch chezmoi` to `init` on a fresh machine. Review existing files before accepting replacements. On Windows, back up `$PROFILE` first. The profile replaces Oh My Posh and fnm initialization with Starship and mise; it does not uninstall anything. Select a Nerd Font for icons. If Atuin already has a `~/.atuin/config.toml`, reconcile it with `~/.config/atuin/config.toml` first: the former takes precedence.

## Everyday use

- `chezmoi cd` opens a shell in the source checkout. `chezmoi edit --apply <path>` edits the source for a target and applies it.
- `chezmoi diff` previews changes. Use `chezmoi re-add <path>` for direct edits to non-templated files. Edit shared Zed and tealdeer settings under `home/dot_config/`, not the Windows include templates.
- Commit changes in the source checkout. `chezmoi update` pulls and applies the current branch. To leave the test branch after merge, run `chezmoi git -- switch main` then `chezmoi update`.
- Keep work email and certificate overrides in `~/.gitconfig.local`, outside this repo. Git reads it at the end of the managed config. A separate `~/.gitconfig` can still override it; check `git config --show-origin --get user.email`.

## One-time Stow migration (macOS and Fedora)

1. Keep the existing Stow checkout intact. Save any local changes and back up the checkout and your existing configs, including unmanaged files, outside the repo. Note which packages are linked. The final Stow layout is tagged `stow-final`.
2. Install chezmoi and Git first. From outside the Stow checkout, run `chezmoi init` with the URL above **without** `--apply`. Review `chezmoi managed` and inspect existing targets, including directory links under `~/.config`.
3. On Fedora, check `ls -l /etc/dnf/dnf.conf`. If it links into the old checkout, back up its resolved contents and restore the original distro file as a regular file before retiring the checkout. The Fedora installer now installs a DNF5 drop-in; explicit values in the main file take precedence.
4. From the old checkout, preview unlinking **only the packages you actually stowed**. Example for this Mac (adjust the path and package list):

   ```sh
   cd ~/dotfiles
   packages=(atuin fastfetch ghostty git mise starship superfile tealdeer tmux zed zsh)
   stow -n -v -D -t "$HOME" "${packages[@]}"
   ```

   In Bash or Zsh, after checking the preview, repeat without `-n`. Do not delete entire config directories: some contain unmanaged siblings.
5. Run `chezmoi diff`, `chezmoi apply --less-interactive`, then `chezmoi verify`. Check Git's effective email and open a fresh shell. Keep the old checkout and backup until satisfied.

To roll back, save any new edits and move only the newly applied files aside. Restore the backup and re-stow the recorded packages from the old checkout. Do not remove `~/.config` or `~/.gitconfig.local`.
