{
  description = "Discord Phoenix (native desktop client), packaged from NixOS/nixpkgs#600743";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs =
    { self, nixpkgs }:
    let
      system = "x86_64-linux";
      inherit (nixpkgs) lib;

      isPhoenix = pkg: lib.hasPrefix "discord-phoenix" (lib.getName pkg);

      pkgs = import nixpkgs {
        inherit system;
        config.allowUnfreePredicate = isPhoenix;
        overlays = [ self.overlays.default ];
      };

      variant =
        prev: channel:
        prev.discord-phoenix.override {
          pname = "discord-phoenix-${channel}";
          inherit channel;
        };
    in
    {
      overlays.default = final: prev: {
        discord-phoenix = final.callPackage ./pkgs/discord-phoenix/package.nix { };
        discord-phoenix-stable = variant final "stable";
        discord-phoenix-ptb = variant final "ptb";
        discord-phoenix-canary = variant final "canary";
        discord-phoenix-development = variant final "development";
      };

      packages.${system} = {
        inherit (pkgs)
          discord-phoenix
          discord-phoenix-stable
          discord-phoenix-ptb
          discord-phoenix-canary
          discord-phoenix-development
          ;
        default = pkgs.discord-phoenix;
      };

      apps.${system} = lib.genAttrs [
        "discord-phoenix"
        "discord-phoenix-stable"
        "discord-phoenix-ptb"
        "discord-phoenix-canary"
        "discord-phoenix-development"
      ] (name: {
        type = "app";
        program = lib.getExe self.packages.${system}.${name};
      }) // {
        default = self.apps.${system}.discord-phoenix;
      };

      checks.${system} = {
        inherit (pkgs.discord-phoenix.passthru.tests) noFHSEnv;
      };

      formatter.${system} = pkgs.nixfmt-rfc-style;
    };
}
