# zmk-cli Nix Flake

This Nix flake provides the `zmk-cli` package, a command-line tool for ZMK firmware development.

## Supported Systems

- `x86_64-linux`
- `aarch64-darwin`

## Usage

### Adding to Your System

Add this flake as an input in your `flake.nix`:

```nix
{
  inputs = {
    zmk-cli.url = "github:FKouhai/zmk-cli-flake/main";  # Replace with actual repo URL
  };

  outputs = { self, nixpkgs, zmk-cli }: {
    # Your outputs here
  };
}
```

Then, include the package in your system packages:

```nix
{
  # In your perSystem or configuration
  environment.systemPackages = [
    zmk-cli.packages.${system}.default
  ];
}
```

### Running Directly

You can run `zmk-cli` directly without installing:

```bash
nix run github:FKouhai/zmk-cli-flake
```

## Building

To build the package locally:

```bash
nix build
```

The built package will be in `result/bin/zmk-cli`.
