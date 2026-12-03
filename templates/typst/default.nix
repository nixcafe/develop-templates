{ inputs, ... }:
{
  description = "Typst dev shell with typst, tinymist, and typstyle";
  path = "${inputs.templates-typst}";
  welcomeText = ''
    # Typst

    - `nix develop` opens a shell with typst, tinymist, and typstyle.
    - `typst watch main.typ` rebuilds `main.pdf` on save.
    - `nix fmt` formats the Nix files.
    - `nix flake check` runs nixfmt, deadnix, statix, and typstyle.
  '';
}
