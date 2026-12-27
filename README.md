# fj-nix-auto-review

Small action that does roughly the same as [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
This is also locally runnable through `nix run git+https://git.bartoosteen.nl/actions/fj-nix-auto-review`.

## Usage

Below is an example of how to run this action. It assumes you have Nix installed in the action container,
otherwise obviously the review cannot run anyway.

```yaml
name: review PR
"on":
  pull_request:
    types: [labeled]
jobs:
  review:
    if: github.event.label.name == 'Auto-review'
    steps:
      - uses: actions/checkout@11d5960a326750d5838078e36cf38b85af677262 # v4.4.0
        with:
          fetch-depth: 0 # required, the action must be able to find the merge-base commit
      - uses: https://git.bartoostveen.nl/actions/fj-nix-auto-review@9751db53682fb27f33ba6acfbff768bda21d76bb # v1.0.0
```

<!-- action-docs-header source="action.yml" -->

<!-- action-docs-header source="action.yml" -->

<!-- action-docs-inputs source="action.yml" -->

## Inputs

| name                      | description                                                                                      | required | default  |
| ------------------------- | ------------------------------------------------------------------------------------------------ | -------- | -------- |
| `remote`                  | Git remote pointing at Forgejo                                                                   | `true`   | `origin` |
| `jobs`                    | Maximum number of parallel builds                                                                | `false`  | `""`     |
| `attr`                    | Flake attribute to evaluate (default: hydraJobs.${builtins.currentSystem})                       | `false`  | `""`     |
| `pr`                      | The PR number to review, falls back to github.event.pull_request.number                          | `false`  | `""`     |
| `post`                    | Whether to send the review result as comment                                                     | `true`   | `true`   |
| `review`                  | Whether to send the review result as approval/requested changes, implies post=true               | `true`   | `true`   |
| `auto_merge`              | Enable auto-merge if the review approves the PR, implies review=true                             | `false`  | `false`  |
| `auto_merge_require_diff` | Whether to require a diff of at least one (non-additional) package for auto_merge to take effect | `false`  | `true`   |
| `api_key`                 | API key to use for sending the review, falls back to FORGEJO_TOKEN                               | `false`  | `""`     |
| `additional_flags`        | Additional flags to pass to `review-pr`                                                          | `false`  | `""`     |

<!-- action-docs-inputs source="action.yml" -->

<!-- action-docs-outputs source="action.yml" -->

<!-- action-docs-outputs source="action.yml" -->

<!-- action-docs-runs source="action.yml" -->

## Runs

This action is a `composite` action.
<!-- action-docs-runs source="action.yml" -->
