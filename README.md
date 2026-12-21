# homebrew-tap

Homebrew tap for [openx](https://github.com/whinc/openx):

```sh
brew install whinc/tap/openx
```

`Formula/openx.rb` is regenerated from the latest openx release by
`.github/workflows/update.yml` (hourly, or `workflow_dispatch`); `scripts/update.sh`
rewrites it from the release's `SHA256SUMS`.
