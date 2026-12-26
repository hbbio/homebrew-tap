# Homebrew tap for Rust Commander

[Rust Commander](https://github.com/hbbio/rc) is a dual-pane terminal file manager with Midnight Commander key bindings. When another program creates a file, the directory listing updates while you work.

## Install from source

Use a GitHub account with read access to this tap. If you use SSH with GitHub, run the following commands.

```sh
brew tap hbbio/tap git@github.com:hbbio/homebrew-tap.git
brew install hbbio/tap/rust-commander
brew test hbbio/tap/rust-commander
rust-commander
```

For HTTPS, use `brew tap hbbio/tap https://github.com/hbbio/homebrew-tap.git` with your Git credential manager. The formula builds the pinned release with Rust and checks the source checksum. The first build takes a few minutes.

The tap installs `rust-commander` so it can coexist with the Plan 9 shell named `rc`. The program still identifies itself as `rc` in help and version output. It uses your existing rc settings.

## Update or remove

```sh
brew update
brew upgrade hbbio/tap/rust-commander
```

To remove the package and the tap, run `brew uninstall hbbio/tap/rust-commander` and `brew untap hbbio/tap`. Your personal configuration stays on disk.
