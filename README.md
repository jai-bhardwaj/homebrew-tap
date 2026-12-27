# homebrew-tap

Homebrew tap for [Lanternhex](https://github.com/jai-bhardwaj/lanternhex), a Mac app for Kubernetes. It was called K8Secret until version 0.7.2.

```bash
brew install --cask jai-bhardwaj/tap/lanternhex
```

If you have the old entry, `k8secret`, move to the new one with:

```bash
brew update && brew upgrade --cask jai-bhardwaj/tap/lanternhex
```

A plain `brew upgrade` may leave the old version in place without a word. If the app has already updated itself, its file keeps the name K8Secret.app until the next version comes through Homebrew.

The version and checksum here are changed after each Lanternhex release. The entry needs Homebrew 6.0.16 or newer; `brew update` brings it.
