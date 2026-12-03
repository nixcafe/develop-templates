{ inputs, ... }:
{
  description = "age-encrypted secrets with ragenix and YubiKey keys";
  path = "${inputs.templates-secrets}";
  welcomeText = ''
    # Secrets

    - Run `git init && git add -A` before `nix develop` or `nix run .#update-secrets`.
    - Replace the placeholder keys in `develop/lib/keys/default.nix` and `develop/lib/settings/default.nix` before encrypting secrets.
    - `nix develop` opens a shell with ragenix and age-plugin-yubikey.
    - `nix run .#update-secrets` writes the generated `.age` files into the repo.
    - `nix fmt` formats the Nix files.
    - `nix flake check` runs nixfmt, deadnix, and statix.
  '';
}
