{ inputs, ... }:
{
  description = "Python project with a Nix package, ruff hooks, and the version from requires-python";
  path = "${inputs.templates-python}";
  welcomeText = ''
    # Python

    - Run `git init && git add -A` before `nix develop` so editable installs and git hooks work.
    - `nix develop` opens a shell with Python, uv, and the project dependencies.
    - `nix build` builds the package from `pyproject.toml` and `uv.lock`.
    - `nix fmt` formats the Nix files.
    - `nix flake check` runs ruff, ruff-format, nixfmt, deadnix, and statix.
  '';
}
