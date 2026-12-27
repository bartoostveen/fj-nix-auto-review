{
  description = "Small action that does roughly the same as nixpkgs-review";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    flake-parts.url = "github:hercules-ci/flake-parts";
    treefmt-nix = {
      url = "github:numtide/treefmt-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    bart-packages = {
      url = "git+https://git.bartoostveen.nl/bart/nix-packages.git";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        treefmt-nix.follows = "treefmt-nix";
        flake-parts.follows = "flake-parts";
      };
    };
  };

  outputs =
    inputs@{ flake-parts, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "aarch64-darwin"
      ];

      imports = [
        inputs.treefmt-nix.flakeModule
      ];

      perSystem =
        {
          pkgs,
          inputs',
          ...
        }:

        let
          inherit (inputs'.bart-packages.packages)
            action-docs
            ;

          inherit (pkgs)
            markdownlint-cli2
            ;
        in
        {
          treefmt = {
            programs.nixfmt.enable = true;
            programs.deadnix.enable = true;
            programs.yamlfmt.enable = true;

            programs.actionlint.enable = true;
            settings.formatter.actionlint.options = [
              "-config-file"
              ".forgejo/actionlint.yaml"
            ];
            settings.formatter.action-docs = {
              command = pkgs.writeShellApplication {
                name = "run-action-docs";
                runtimeInputs = [
                  action-docs
                  markdownlint-cli2
                ];
                text = ''
                  set -e
                  for file in "$@"; do
                    action="$(dirname "$file")/action.yml"  
                    if [ ! -f "$action" ]; then
                      continue
                    fi

                    # HACK: because action-docs writes to the file anyway
                    orig_time=$(stat -c "@%Y" "$file")
                    pre_hash=$(sha256sum "$file" | cut -d' ' -f1)

                    pushd "$(dirname "$file")"
                    action-docs -u -s "$action"
                    popd

                    sed -i -e 's|<p>||g' -e 's|</p>||g' "$file"
                    sed -i -e 's|<code>|`|g' -e 's|</code>|`|g' "$file"
                    markdownlint --fix "$file" || true # leniently accept defeat if action-docs made a mess
                    post_hash=$(sha256sum "$file" | cut -d' ' -f1)
                    if [ "$pre_hash" = "$post_hash" ]; then
                      touch -d "$orig_time" "$file"
                    fi
                  done 
                '';
              };
              includes = [
                "**/README.md"
                "README.md"
              ];
            };
          };

          packages.default = pkgs.writeShellApplication {
            name = "review-pr";
            text = builtins.readFile ./bin/review-pr.sh;
            runtimeInputs = [
              pkgs.bash
              pkgs.coreutils
              pkgs.curl
              pkgs.forgejo-cli
              pkgs.git
              pkgs.gnused
              pkgs.jq
              pkgs.nix-eval-jobs
            ];
            derivationArgs.postCheck = ''
              mkdir -p $out/share
              cp --no-preserve all ${./share/review-pr-compare.jq} \
                $out/share/review-pr-compare.jq
            '';
          };

          devShells.default = pkgs.mkShell {
            packages = [
              action-docs
              markdownlint-cli2
            ];
          };
        };
    };
}
