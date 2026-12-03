{ inputs, ... }:
{
  description = "Nix dev shell with nixfmt, deadnix, statix, and pre-commit hooks";
  path = "${inputs.templates-nix}";
  welcomeText = ''
    # Nix

    - `nix develop` opens a shell with nixfmt, deadnix, and statix.
    - `nix fmt` formats the Nix files.
    - `nix flake check` runs nixfmt, deadnix, and statix.
  '';
}
