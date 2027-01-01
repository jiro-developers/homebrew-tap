# Contributing

Use English for documentation, commit messages, pull request titles and descriptions, and release notes. Keep command names and identifiers exactly as they appear in the code.

## Commits

Use `type: summary` or `type(scope): summary`. Start the summary with an imperative verb, omit the trailing period and keep the subject under 72 characters. Use the body to explain why the change matters when the subject alone is insufficient.

- `chore: update Dropshot CLI to 0.1.0`
- `test: verify the installed CLI version`
- `docs: clarify the Homebrew upgrade steps`

## Before opening a pull request

For a formula update, link to the [upstream release](https://github.com/jiro-developers/dropshot-cli/releases). Verify the downloaded archive against the published SHA-256 checksum. Update the URL and digest together.

From a clean installation of your modified tap, run the following checks and include the results and platform in your pull request.

```sh
brew test jiro-developers/tap/dropshot
brew audit --strict jiro-developers/tap/dropshot
```
