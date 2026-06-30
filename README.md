# Aspenini Homebrew Tap

Homebrew formulae and casks maintained by
[Aspenini](https://github.com/Aspenini).

## Install a package

Install a package directly:

```sh
brew install Aspenini/tap/<formula>
```

Homebrew will add the tap automatically. Alternatively, add the tap first:

```sh
brew tap Aspenini/tap
brew install <formula>
```

To use a package in a `Brewfile`:

```ruby
tap "Aspenini/tap"
brew "<formula>"
```

For graphical applications distributed as casks:

```sh
brew install --cask Aspenini/tap/<cask>
```

## Available packages

| Package | Type | Install |
| --- | --- | --- |
| [Memory Pak](https://github.com/Aspenini/Memory-Pak) | macOS application | `brew install --cask Aspenini/tap/memory-pak` |

## Maintainer documentation

See [CONTRIBUTING.md](CONTRIBUTING.md) for the information needed to add a
project, local validation commands, and the release workflow.

## Homebrew documentation

Run `brew help`, read `man brew`, or visit
[Homebrew's documentation](https://docs.brew.sh).
