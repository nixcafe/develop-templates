{ inputs, ... }:
{
  description = "NixOS, nix-darwin, and Home Manager configs with installer image recipes";
  path = "${inputs.templates-nix-config}";
  welcomeText = ''
    # Nix config

    - `nix develop` opens a shell with the Nix linters.
    - `nix fmt` formats the Nix files.
    - `nix flake check` runs nixfmt, deadnix, and statix.
    - `nix build .#images.graphical.iso-installer` builds an installer ISO.
  '';
}
