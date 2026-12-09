{ pkgs, ... }:

{
  home.packages = with pkgs; [
    dotnet-sdk
    jdk21
    python3
    bruno
    beekeeper-studio
    nodejs_24
    bun
    pnpm
    yarn
    typescript
    go
    cargo
    rustc
    rustfmt
    clippy
    gcc
    postgresql
    valkey
    codex
    pgcli
    gnumake
    gleam
    beamPackages.erlang
    rebar3
    sqlite
  ];

  home.sessionVariables = {
    NPM_CONFIG_PREFIX = "$HOME/.npm-global";
    COREPACK_HOME = "$HOME/.cache/node/corepack";
  };

  home.sessionPath = [
    "$HOME/.npm-global/bin"
  ];
}
