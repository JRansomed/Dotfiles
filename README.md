# dotfiles

My dotfiles for the world to see.

"Borrowed" from [baileytj3](https://github.com/baileytj3/dotfiles), then
rearranged until they felt like mine. Thanks for sharing!

## Installing

```
$ git clone https://github.com/JRansomed/dotfiles.git
$ cd dotfiles
$ make all
```

This pulls the latest changes, backs up your existing dotfiles to `backup/`, and
symlinks these into your home directory. Keep the cloned folder around: the
symlinks point into it.

Settings for a single machine go in `~/.bashrc_local`, which stays out of the repo.

To undo it, run `make clean`. It removes the symlinks and restores your backups.
