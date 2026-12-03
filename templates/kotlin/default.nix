{ inputs, ... }:
{
  description = "Kotlin dev shell with GraalVM CE, kotlinc, and Gradle";
  path = "${inputs.templates-kotlin}";
  welcomeText = ''
    # Kotlin

    - `nix develop` opens a shell with GraalVM CE, kotlinc, and Gradle.
    - `nix fmt` formats the Nix files.
    - `nix flake check` runs nixfmt, deadnix, and statix.
  '';
}
