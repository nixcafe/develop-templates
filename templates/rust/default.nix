{ inputs, ... }:
{
  description = "Rust dev shell with cargo, rustc, clippy, rustfmt, and rust-src";
  path = "${inputs.templates-rust}";
  welcomeText = ''
    # Rust

    - `nix develop` opens a shell with cargo, rustc, clippy, and rustfmt.
    - `nix build` builds the package from `Cargo.toml`.
    - `nix fmt` formats the Nix files.
    - `nix flake check` runs cargo check, clippy, rustfmt, and the Nix linters.
  '';
}
