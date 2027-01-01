# Dotfiles

Personal dotfiles for macOS, Linux, and Windows, managed with [chezmoi](https://www.chezmoi.io/). Source files live in `home/`.

## Install

```sh
chezmoi init https://github.com/petrmiko/dotfiles.git
chezmoi diff
chezmoi apply
```

## Edit

```sh
chezmoi edit --apply <path>
```

## Update

```sh
chezmoi update
```
