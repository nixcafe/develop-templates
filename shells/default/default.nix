{
  inputs,
  pkgs,
  system,
  ...
}:
let
  inherit (inputs.self.checks.${system}) git-hooks;
in
pkgs.mkShell {
  packages = git-hooks.enabledPackages;
  inherit (git-hooks) shellHook;
}
