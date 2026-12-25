# Homebrew Tap for WrongNotebook（小马错题本）

Official Homebrew tap for [WrongNotebook](https://github.com/margrop/wrong-notebook).

## Install

```bash
brew install --cask --no-quarantine margrop/tap/wrong-notebook
```

Or tap first:

```bash
brew tap margrop/tap
brew install --cask --no-quarantine wrong-notebook
```

## Upgrade

```bash
brew upgrade --cask --no-quarantine wrong-notebook
```

## Uninstall

```bash
brew uninstall --cask wrong-notebook
```

> Note: WrongNotebook macOS packages are currently ad-hoc signed without Apple notarization, so `--no-quarantine` is recommended to avoid Gatekeeper blocking the first launch.
