{ inputs, ... }:
{
  description = "LaTeX dev shell with TeX Live, latexmk, texlab, chktex, and latexindent";
  path = "${inputs.templates-latex}";
  welcomeText = ''
    # LaTeX

    - `nix develop` opens a shell with TeX Live, latexmk, and texlab.
    - `latexmk -pdf main.tex` builds `main.pdf`.
    - `nix fmt` formats the Nix files.
    - `nix flake check` runs nixfmt, deadnix, and statix.
  '';
}
