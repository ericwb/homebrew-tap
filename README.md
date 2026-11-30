# ericwb/homebrew-tap

Homebrew formulae for my projects.

```sh
brew install ericwb/tap/mempig
```

or

```sh
brew tap ericwb/tap
brew install mempig
```

| Formula | Description |
|---------|-------------|
| [mempig](https://github.com/ericwb/mempig) | Show memory usage and the processes hogging it |

## Releasing a new mempig version

1. Tag and publish the release in `ericwb/mempig` (e.g. `v0.0.2`).
2. Update `url` and `sha256` in `Formula/mempig.rb`:

   ```sh
   curl -sL https://github.com/ericwb/mempig/archive/refs/tags/v0.0.2.tar.gz | shasum -a 256
   ```

   or let Homebrew do it: `brew bump-formula-pr --url <tarball-url> ericwb/tap/mempig`
