# Karya Labs Homebrew tap

Homebrew casks for [Karya Labs](https://github.com/karyalabs) apps. Today
that is [Matty](https://karyalabs.dev/matty/), a native desktop client for
Mattermost.

```sh
brew install --cask karyalabs/tap/matty
```

This repository used to be `karyalabs/homebrew-matty`. The old
`karyalabs/matty/matty` name still works, and a tap added under it keeps
updating.

The cask installs the signed, notarized DMG from the newest stable release
on [GitHub Releases](https://github.com/karyalabs/matty/releases). Betas
are not published here: switch to the beta channel in Matty's
Settings > Advanced instead.

Matty updates itself, so `brew upgrade` leaves an installed copy alone
unless you pass `--greedy`.

## How the cask is updated

Nothing here is edited by hand. `Casks/matty.rb` is generated from
[`packaging/homebrew/matty.rb`](https://github.com/karyalabs/matty/blob/master/packaging/homebrew/matty.rb)
by Matty's Release workflow for each stable release, which opens and merges
the bump pull request. Until the first stable release the file is that
template, with no version filled in.

Matty is an unofficial client, not made or endorsed by Mattermost, Inc.
