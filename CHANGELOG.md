# fj-nix-auto-review

Small action that does roughly the same as [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
This is also locally runnable through `nix run git+https://git.bartoosteen.nl/actions/fj-nix-auto-review`.

<!-- towncrier release notes start -->

# fj-nix-auto-review 1.2.1 (2026-12-28)

## Features

- Added a `auto_merge_require_diff` input flag that, when set, requires at least one changed derivation before auto-merging after approval.


# fj-nix-auto-review 1.2.0 (2026-12-28)

## Features

- Added an `auto_merge` flag that automatically merges a PR with diff when checks pass and the review was approved.


# fj-nix-auto-review 1.1.0 (2026-12-27)

## Features

- Added `attr` input which specifies what flake output to evaluate for the review process.


# fj-nix-auto-review 1.0.2 (2026-12-27)

## Misc

- Fixed a bug in the release process.


# fj-nix-auto-review 1.0.1 (2026-12-27)

## Misc

- Added changelogs
- Fixed fields being incorrectly marked as "`required`".
- Renamed `additional-flags` -> `additional_flags`.


# fj-nix-auto-review 1.0.0 (2026-12-27)

## Features

- Initial release.
