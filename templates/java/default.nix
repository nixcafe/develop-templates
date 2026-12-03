{ inputs, ... }:
{
  description = "Java dev shell with GraalVM CE, Maven, and Gradle";
  path = "${inputs.templates-java}";
  welcomeText = ''
    # Java

    - `nix develop` opens a shell with GraalVM CE, Maven, and Gradle.
    - `nix fmt` formats the Nix files.
    - `nix flake check` runs nixfmt, deadnix, and statix.
  '';
}
