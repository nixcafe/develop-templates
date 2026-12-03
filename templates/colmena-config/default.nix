{ inputs, ... }:
{
  description = "NixOS, nix-darwin, and Home Manager configs with Colmena deployment";
  path = "${inputs.templates-colmena-config}";
  welcomeText = ''
    # Colmena config

    - `nix develop` opens a shell with colmena and the Nix linters.
    - `nix fmt` formats the Nix files.
    - `nix flake check` runs nixfmt, deadnix, and statix.
    - Set deploy targets in `colmena/colmenaHive/deployments.nix`, then run `colmena apply`.
  '';
}
