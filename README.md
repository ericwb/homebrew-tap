# ericwb/homebrew-tap

Homebrew formulae for my projects.

```sh
brew install ericwb/tap/mempig
brew install ericwb/tap/diskpig
```

or

```sh
brew tap ericwb/tap
brew install mempig diskpig
```

| Formula | Description |
|---------|-------------|
| [mempig](https://github.com/ericwb/mempig) | Show memory usage and the processes hogging it |
| [diskpig](https://github.com/ericwb/diskpig) | Show disk usage and the files hogging it |

## Releasing a new version

The steps are the same for every formula; mempig is the example.

1. Tag and publish the release in `ericwb/mempig` (e.g. `v0.1.2`). There is no need to edit
   `Cargo.toml`: the version comes from the tag, and the formula writes it into
   `Cargo.toml` before building.
2. Update `url` and `sha256` in `Formula/mempig.rb`:

   ```sh
   curl -sL https://github.com/ericwb/mempig/archive/refs/tags/v0.1.2.tar.gz | shasum -a 256
   ```

   or let Homebrew do it: `brew bump-formula-pr --url <tarball-url> ericwb/tap/mempig`
