# Obsolete, but don't delete this branch

The READMEs of v9.5 through v12.0 load their screenshots from this branch. Deleting it would break those images for anyone viewing these versions on GitHub.

Nothing else uses this branch. Don't add or update screenshots here. The current ones are in [`docs/images`](https://github.com/PatrickF1/fzf.fish/tree/main/docs/images) on `main`.

## History

[Fisher](https://github.com/jorgebucaran/fisher) installs a plugin by downloading an archive of its whole repo. The README's GIFs used to be on `main`, which added 6.8 MB to that download. In April 2022, they were moved to this branch to make installs faster, as [suggested by @IlanCosman](https://github.com/PatrickF1/fzf.fish/discussions/234). Screenshots replaced the GIFs later that year.

In December 2026, the screenshots [moved to `main`](https://github.com/PatrickF1/fzf.fish/pull/336). They're marked `export-ignore` in `.gitattributes`, so GitHub leaves them out of the archive and installs stay fast without a separate branch.
