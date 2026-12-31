# dotfiles

Personal dotfiles for macOS (zsh, Homebrew, git aliases, vim). Dotfiles live in
this repo and are symlinked back into `$HOME`. [Task](https://taskfile.dev)
automates moving files in and out of the repo.

## Contents

| Path | Purpose |
|------|---------|
| `dotfiles/.zshrc` | zsh config: Homebrew, `PATH`, completions, GPG, aliases |
| `dotfiles/.aliases` | Sources every file in `~/.aliases.d/` |
| `dotfiles/.aliases.d/git` | Git aliases (`g`, `ga`, `gc`, `gst`, `glol`, ...) |
| `dotfiles/.vimrc` | Vim config |
| `Taskfile.yaml` | Tasks for managing dotfiles |

Everything in `dotfiles/` is symlinked to the same name in `$HOME`.

## Setup

Prerequisites: [Homebrew](https://brew.sh), `git`, and
[Task](https://taskfile.dev) (`brew install go-task`).

```sh
git clone git@github.com:civil-toby/dotfiles.git ~/src/civil-toby/dotfiles
```

### Include the Taskfile from your home directory

Create `~/Taskfile.yaml` that includes this repo's Taskfile, so the tasks are
available as `task dot:<name>` whenever you're in `$HOME`:

```yaml
version: '3'

includes:
  dot: 'src/civil-toby/dotfiles/Taskfile.yaml'
```

The include path is relative to `~/Taskfile.yaml`; adjust it if you cloned
elsewhere.

### Link the dotfiles

Symlinks every file and directory in `dotfiles/` into `$HOME`:

```sh
cd ~
task dot:setup
```

`setup` calls `link` for each entry. `link` skips entries that are already
linked correctly, and asks before replacing anything that already exists
(`ln -si`).

## Usage

### Link a single dotfile

```sh
task dot:link FILE=.vimrc
```

`FILE` is a name inside `dotfiles/`.

### Add a dotfile to the repo

Moves the file into the repo, symlinks it back, and commits it. Run it from
the directory containing the file, since `FILE` is resolved relative to your
current directory.

```sh
cd ~
task dot:move FILE=.gitconfig   # alias: dot:mv
```

`FILE` must be a regular file or directory (not a symlink). Failures roll back
the move.

### Undo a move

Moves the file back to its original location and commits its removal from the
repo:

```sh
cd ~
task dot:revert FILE=.gitconfig   # alias: dot:rv
```

The destination must be a symlink or not exist.

### List tasks

```sh
task --list
```
