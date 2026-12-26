# hbbio Homebrew tap

This tap distributes public projects maintained by hbbio. Only add a formula when its source, documentation and releases are public. Keep private projects in a separate private repository.

## Install Rust Commander

[Rust Commander](https://github.com/hbbio/rc) is a dual-pane terminal file manager with Midnight Commander key bindings. When a build creates a file, the directory listing updates while you work.

```sh
brew install hbbio/tap/rust-commander
brew test hbbio/tap/rust-commander
rust-commander
```

The formula builds the tagged source with Rust and checks the source archive checksum. The first build takes a few minutes. The installation test passed on Apple Silicon with macOS 27.3.

The tap installs `rust-commander` so it can coexist with the Plan 9 shell named `rc`. The program identifies itself as `rc` in help and version output. It uses your existing rc settings.

## Update or remove

```sh
brew update
brew upgrade hbbio/tap/rust-commander
```

To remove the package and the tap, run `brew uninstall hbbio/tap/rust-commander` and `brew untap hbbio/tap`. Your personal configuration stays on disk.
