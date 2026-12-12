# discord-phoenix-flake

Flake for Discord Phoenix (Discord's native desktop client), x86_64-linux only (Darwin and aarch64-linux support removed).
Package files in `pkgs/discord-phoenix/` come from
[NixOS/nixpkgs#600743](https://github.com/NixOS/nixpkgs/pull/600743) at commit `11b9cf5`.

## Packages

| Attribute                     | Channel                     |
| ----------------------------- | --------------------------- |
| `discord-phoenix` (default)   | stable, else development    |
| `discord-phoenix-stable`      | stable                      |
| `discord-phoenix-ptb`         | ptb                         |
| `discord-phoenix-canary`      | canary                      |
| `discord-phoenix-development` | development                 |

Run it: `nix run .#discord-phoenix-canary`

## NixOS

```nix
{
  inputs.discord-phoenix.url = "path:/path/to/discord-phoenix-flake";

  # in a module:
  nixpkgs.overlays = [ inputs.discord-phoenix.overlays.default ];
  nixpkgs.config.allowUnfreePredicate = pkg: lib.hasPrefix "discord-phoenix" (lib.getName pkg);
  environment.systemPackages = [ pkgs.discord-phoenix ];
}
```

Overrides: `pkgs.discord-phoenix.override { useFHSEnv = false; commandLineArgs = [ "--foo" ]; }`

## Updating

`./pkgs/discord-phoenix/update.sh` rewrites `sources.json` from Discord's update manifests.
