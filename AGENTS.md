# AGENTS.md

Nix flake that publishes 13 templates for `nix flake init`. It calls purr `mkFlake` with `src = ./.`, so outputs come from the directories below.

## Layout

```text
flake.nix                     inputs, mkFlake call, and formatter
templates/<name>/default.nix  one template per directory
shells/default/default.nix    dev shell
checks/git-hooks/default.nix  nixfmt, deadnix, and statix hooks
.github/workflows/            PR check and FlakeHub publish
```

## Templates

- A template file is `{ inputs, ... }: { description; path; welcomeText; }`.
- Eleven templates use a non-flake input named `templates-<name>` that points at `github:nixcafe-develop/<repo>`. The `secrets` template uses the `nix-secrets` repo.
- `purr` and `purr-flake-parts` use `${inputs.purr}/template/default` and `${inputs.purr}/template/flake-parts`.
- `welcomeText` lists only commands the template supports. Read the source repo before you mention one:
  - `nix fmt` needs a formatter: every `nixcafe-develop` template exposes inline `nixfmt-tree` via `outputsBuilder`, and `purr` also provides a formatter (`purr-flake-parts` does not).
  - `nix build` needs `packages.default`: `python`, `rust`.
  - `nix flake check` is supported by every `nixcafe-develop` template, including `java`, `kotlin`, and `node` (all enable `nixfmt`, `deadnix`, and `statix` hooks).
  - `purr` and `purr-flake-parts` have no dev shell.
- When you add or remove a template, update the README table.

## Nix rules

- Use the top-level `system` argument in per-system flake files (`checks/`, `shells/`, `apps/`, `outputsBuilder`). Use `pkgs.stdenv.hostPlatform.system` in modules and packages. Do not use `pkgs.system`.
- The dev shell takes its packages and `shellHook` from `checks.<system>.git-hooks`. Add tools as hooks, not as shell packages.
- The formatter is `pkgs.nixfmt-tree`. Plain `pkgs.nixfmt` breaks `nix fmt` with no arguments because it reads stdin.
- Nix only sees files tracked by git. Run `git add -N <file>` on new files before evaluating.
- Do not edit `flake.lock` by hand. Use `nix flake update <input>`.

## Checks

```bash
nixfmt --check $(git ls-files '*.nix')
deadnix -L --fail
statix check
nix flake check --all-systems --no-build
nix flake check
```

## Style

- Plain, short English in docs, comments, `description`, and `welcomeText`. No semicolons in prose and no em-dashes.
- Commit messages use `type: description`, for example `docs: update template table`.
