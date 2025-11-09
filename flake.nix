{
  description = "Flake to install the zmk-cli";
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    flake-parts.url = "github:hercules-ci/flake-parts";
  };
  outputs =
    {
      self,
      nixpkgs,
      flake-parts,
      ...
    }@inputs:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [
        "aarch64-darwin"
        "x86_64-linux"
      ];
      perSystem =
        {
          system,
          pkgs,
          self,
          lib,
          ...
        }:
        let
          zmk-cli =
            with pkgs.python311Packages;
            buildPythonPackage rec {
              pname = "zmk-cli";
              version = "0.3.2";
              src = pkgs.fetchFromGitHub {
                repo = "zmk-cli";
                owner = "zmkfirmware";
                rev = "v${version}";
                hash = "sha256-KFuP3o442rlnI6TEou+SG7xkvqeE+IHALD9xuMbVl3Q=";
              };
              pyproject = true;
              postPatch = ''
                sed -i 's/typer >= 0.16.0, < 0.17.0/typer >= 0.16.0/' pyproject.toml
                sed -i 's/dacite >= 1.9.2, < 2.0.0/dacite >= 1.9.1, < 2.0.0/' pyproject.toml
                sed -i 's/mako >= 1.3.10, < 2.0.0/mako >= 1.3.10.dev0, < 2.0.0/' pyproject.toml
              '';
              propagatedBuildInputs = [
                dacite
                mako
                rich
                ruamel-yaml
                shellingham
                typer
                west
              ];
              nativeBuildInputs = [
                setuptools
                setuptools-scm
                pkgs.installShellFiles
              ];
              postInstall = ''
                installShellCompletion --cmd zmk \
                  --bash <($out/bin/zmk --show-completion) \
                  --zsh <($out/bin/zmk --show-completion)\
                  --fish <($out/bin/zmk --show-completion)
              '';
            };

        in
        {
          packages = {
            default = zmk-cli;
          };
        };
    };
}
