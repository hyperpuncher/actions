# actions

shared GitHub Actions and reusable workflows for hyperpuncher repos.

## composite actions

- `hyperpuncher/actions/release-notes@v1` ([docs](release-notes/README.md)): render grouped release notes from git history for one tag.

## reusable workflows

- `hyperpuncher/actions/.github/workflows/publish-aur.yml@v1`: fetch Linux release asset digests, render `-bin` and `-git` `PKGBUILD`/`.SRCINFO`, preserve VCS `pkgver` and bump `pkgrel`, push to AUR.
- `hyperpuncher/actions/.github/workflows/publish-homebrew.yml@v1`: fetch release asset digests, render a Formula or Cask template, push to `hyperpuncher/homebrew-tap`.
- `hyperpuncher/actions/.github/workflows/publish-winget.yml@v1`: fetch Windows release asset digests, render `packaging/winget/*.in` manifests, push branch to `hyperpuncher/winget-pkgs`, open PR to `microsoft/winget-pkgs`.
- `hyperpuncher/actions/.github/workflows/aur-check.yml@v1`: build and validate AUR packages inside `archlinux:base-devel` with pinned Odin.
