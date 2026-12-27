# fj-nix-auto-review

Small action that does roughly the same as [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
This is also locally runnable through `nix run git+https://git.bartoosteen.nl/actions/fj-nix-auto-review`.

<!-- action-docs-header source="action.yml" -->

<!-- action-docs-header source="action.yml" -->

<!-- action-docs-inputs source="action.yml" -->

## Inputs

| name               | description                                                                        | required | default  |
| ------------------ | ---------------------------------------------------------------------------------- | -------- | -------- |
| `remote`           | Git remote pointing at Forgejo                                                     | `true`   | `origin` |
| `jobs`             | Maximum number of parallel builds                                                  | `true`   | `""`     |
| `pr`               | The PR number to review, falls back to github.event.pull_request.number            | `false`  | `""`     |
| `post`             | Whether to send the review result as comment                                       | `true`   | `true`   |
| `review`           | Whether to send the review result as approval/requested changes, implies post=true | `true`   | `true`   |
| `api_key`          | API key to use for sending the review, falls back to FORGEJO_TOKEN                 | `false`  | `""`     |
| `additional_flags` | Additional flags to pass to `review-pr`                                            | `true`   | `""`     |

<!-- action-docs-inputs source="action.yml" -->

<!-- action-docs-outputs source="action.yml" -->

<!-- action-docs-outputs source="action.yml" -->

<!-- action-docs-runs source="action.yml" -->

## Runs

This action is a `composite` action.
<!-- action-docs-runs source="action.yml" -->
