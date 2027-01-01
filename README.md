# Dropshot Homebrew Tap

Install [Dropshot CLI](https://github.com/jiro-developers/dropshot-cli) with Node.js and FFmpeg. The current build is a release candidate.

[CLI quickstart](https://github.com/jiro-developers/dropshot-cli#quickstart) · [npm package](https://www.npmjs.com/package/@dropshot/cli) · [GitHub Releases](https://github.com/jiro-developers/dropshot-cli/releases)

```sh
brew install jiro-developers/tap/dropshot
dropshot --version
dropshot login
dropshot models
```

Preview estimates before adding `--run` to submit a paid job. Local references are uploaded even when requesting an estimate.

## Update

```sh
brew update
brew upgrade jiro-developers/tap/dropshot
```

## Uninstall

```sh
dropshot logout
brew uninstall jiro-developers/tap/dropshot
brew untap jiro-developers/tap
```

The formula verifies the [release archive](https://github.com/jiro-developers/dropshot-cli/releases) against a pinned SHA-256. [Report security concerns privately](https://github.com/jiro-developers/homebrew-tap/security/advisories/new).

## Contributing

See the [contribution guide](CONTRIBUTING.md) for commit conventions and formula checks.
