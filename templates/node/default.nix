{ inputs, ... }:
{
  description = "Node.js dev shell with corepack, ni, Bun, and Deno";
  path = "${inputs.templates-node}";
  welcomeText = ''
    # Node.js

    - `nix develop` opens a shell with Node.js, corepack, ni, Bun, and Deno.
    - `nix fmt` formats the Nix files.
    - `nix flake check` runs nixfmt, deadnix, and statix.
  '';
}
