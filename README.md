# claude-agent-acp-nix

Nix flake package for [`zed-industries/claude-agent-acp`](https://github.com/zed-industries/claude-agent-acp) (ACP adapter for the Claude Agent SDK).

## Install using Nix Flakes

Add this repo as an input and include the package in your system packages.

```nix
# flake.nix
{
  inputs = {
    claude-agent-acp.url = "github:muratoffalex/claude-agent-acp-nix";
  };

  outputs = { self, nixpkgs, claude-agent-acp, ... }: {
    nixosConfigurations.<host> = nixpkgs.lib.nixosSystem {
      # ...
      modules = [
        ({ pkgs, ... }: {
          environment.systemPackages = [
            claude-agent-acp.packages.${pkgs.system}.default
          ];
        })
      ];
    };
  };
}
```

## Update package version

1. Change `version` in `package.nix`
2. Update `src.hash`:
   ```bash
   nix-prefetch-git https://github.com/zed-industries/claude-agent-acp --rev vX.Y.Z
   ```
3. Update `npmDepsHash` (build once, copy hash from Nix error output)
4. Verify:
   ```bash
   nix build
   ```
5. Update flake
   ```bash
   nix flake update
   ```
