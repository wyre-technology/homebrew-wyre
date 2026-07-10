# homebrew-wyre

The official [Homebrew](https://brew.sh/) tap for WYRE Technology command-line tools.

## Installation

```bash
brew tap wyre-technology/wyre
brew install veeam-cli
```

Or in one line:

```bash
brew install wyre-technology/wyre/veeam-cli
```

## Available formulae

| Formula | Description |
|---|---|
| [`veeam-cli`](Formula/veeam-cli.rb) | Manage Veeam backup infrastructure from the command line |

## A note on access

These formulae install packages published to GitHub Packages under the `@wyre-technology` npm scope, which is a private registry — `brew install` will fail with an authentication error unless your npm/GitHub credentials are already configured for `npm.pkg.github.com`. This tap is intended for WYRE-internal and authorized-partner use, not general public installation.

## Adding a new formula

Formulae live in `Formula/*.rb`, one file per tool, following standard [Homebrew formula conventions](https://docs.brew.sh/Formula-Cookbook). Bump the `url` version and re-run `brew install --build-from-source` to verify before merging.
