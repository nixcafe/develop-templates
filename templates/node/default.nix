{ inputs, ... }:
{
  description = "Node.js dev shell with pnpm, Yarn, Bun, Deno, and ni";
  path = "${inputs.templates-node}";
  welcomeText = ''
    # Node.js

    - `nix develop` opens a shell with Node.js, pnpm, Yarn, Bun, Deno, and ni.
    - `nix fmt` formats the Nix files.
    - `nix flake check` runs nixfmt, deadnix, and statix.
  '';
}
