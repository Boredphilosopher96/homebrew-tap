# Rottweiler Homebrew tap

This tap distributes [Rottweiler](https://github.com/Boredphilosopher96/Rottweiler) as one application: the Rust supervisor, compiled OpenTUI client, and native renderer are installed together, while only `rw` is exposed on `PATH`.

Until the first signed stable release:

```sh
brew install --HEAD Boredphilosopher96/tap/rottweiler
rw
```

Stable releases will install with:

```sh
brew install Boredphilosopher96/tap/rottweiler
```

Use `brew upgrade rottweiler` and `brew uninstall rottweiler` for package-managed installations.
