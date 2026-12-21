# homebrew-tap

Homebrew tap for [openx](https://github.com/whinc/openx):

```sh
brew install whinc/tap/openx
```

`scripts/update.sh` regenerates `Formula/openx.rb` from the latest openx release's
`SHA256SUMS`. The openx release workflow runs it and pushes the result with a deploy key
after attaching the assets; `.github/workflows/update.yml` does the same on manual
`workflow_dispatch`.
