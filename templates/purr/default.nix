{ inputs, ... }:
{
  description = "Minimal purr flake using mkFlake";
  path = "${inputs.purr}/template/default";
  welcomeText = ''
    # purr

    - Add outputs under `packages/`, `shells/`, `checks/`, and the other directories purr discovers.
    - `nix flake show` lists the discovered outputs.
    - `nix fmt` formats the Nix files.

    Docs: https://github.com/nixcafe/purr
  '';
}
