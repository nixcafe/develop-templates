{ inputs, ... }:
{
  description = "Minimal purr flake using flake-parts";
  path = "${inputs.purr}/template/flake-parts";
  welcomeText = ''
    # purr with flake-parts

    - Add outputs under `packages/`, `shells/`, `checks/`, and the other directories purr discovers.
    - `nix flake show` lists the discovered outputs.

    Docs: https://github.com/nixcafe/purr
  '';
}
