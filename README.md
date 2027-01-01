# ericwb/homebrew-tap

Homebrew formulae and casks for my projects.

```sh
brew install ericwb/tap/mempig
brew install ericwb/tap/diskpig
brew install ericwb/tap/cpupig
brew install ericwb/tap/ldap-server
brew install --cask ericwb/tap/pigsty   # macOS app
brew install --cask ericwb/tap/almanac  # macOS app
brew install --cask ericwb/tap/kiln     # macOS app
```

or

```sh
brew tap ericwb/tap
brew install mempig diskpig cpupig ldap-server
```

| Formula | Description |
|---------|-------------|
| [mempig](https://github.com/ericwb/mempig) | Show memory usage and the processes hogging it |
| [diskpig](https://github.com/ericwb/diskpig) | Show disk usage and the files hogging it |
| [cpupig](https://github.com/ericwb/cpupig) | Show CPU usage and the processes hogging it |
| [ldap-server](https://github.com/ericwb/ldap-server) | Directory server with certificate and SSH-key auth and change notifications |

| Cask | Description |
|------|-------------|
| [pigsty](https://github.com/ericwb/pigsty) | cpupig, mempig and diskpig as a native macOS app |
| [almanac](https://github.com/ericwb/almanac) | macOS calendar that shows the weather on every day |
| [kiln](https://github.com/ericwb/kiln) | Fast, native macOS text editor in the style of Sublime Text |

## Releasing a new version

The casks update themselves: within about an hour of a pigsty, almanac or kiln release, a workflow here
points its cask at the new version. To do it straight away, run
`gh workflow run update-pigsty.yml -R ericwb/homebrew-tap` (or `update-almanac.yml`, `update-kiln.yml`).

The steps are the same for every formula; mempig is the example.

1. Tag and publish the release in `ericwb/mempig` (e.g. `v0.1.2`). There is no need to edit
   `Cargo.toml`: the version comes from the tag, and the formula writes it into
   `Cargo.toml` before building.
2. Update `url` and `sha256` in `Formula/mempig.rb`:

   ```sh
   curl -sL https://github.com/ericwb/mempig/archive/refs/tags/v0.1.2.tar.gz | shasum -a 256
   ```

   or let Homebrew do it: `brew bump-formula-pr --url <tarball-url> ericwb/tap/mempig`
