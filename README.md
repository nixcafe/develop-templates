# develop-templates

Nix flake templates for development environments, built with [purr](https://github.com/nixcafe/purr).

Docs: [templates.nixcafe.org](https://templates.nixcafe.org) | FlakeHub: [nixcafe/develop-templates](https://flakehub.com/flake/nixcafe/develop-templates)

## Usage

```bash
mkdir my-project && cd my-project
nix flake init -t github:nixcafe/develop-templates#rust
git init && git add -A
nix develop
```

`nix flake init` copies the template into the current directory. Run `git init && git add -A` before `nix develop`, because pre-commit hooks, the `python` editable install, and `secrets` `update-secrets` require a git repository. `nix develop` opens the dev shell and installs the pre-commit hook. With direnv, run `direnv allow` to load the shell on `cd`.

There is no `default` template, so always pass a name. A registry alias saves typing:

```bash
nix registry add beans github:nixcafe/develop-templates
nix flake init -t beans#rust
```

## Templates

| Command | Contents |
|---|---|
| `nix flake init -t github:nixcafe/develop-templates#nix` | nixfmt, deadnix, statix, and pre-commit hooks |
| `nix flake init -t github:nixcafe/develop-templates#node` | Node.js, pnpm, Yarn, Bun, Deno, and ni |
| `nix flake init -t github:nixcafe/develop-templates#python` | Python from `requires-python`, uv2nix, ruff hooks, and a `nix build` package |
| `nix flake init -t github:nixcafe/develop-templates#rust` | cargo, rustc, clippy, rustfmt, rust-src, and a `nix build` package |
| `nix flake init -t github:nixcafe/develop-templates#java` | GraalVM CE, Maven, and Gradle |
| `nix flake init -t github:nixcafe/develop-templates#kotlin` | GraalVM CE, kotlinc, and Gradle |
| `nix flake init -t github:nixcafe/develop-templates#latex` | TeX Live, latexmk, texlab, chktex, and latexindent |
| `nix flake init -t github:nixcafe/develop-templates#typst` | typst, tinymist, and typstyle |
| `nix flake init -t github:nixcafe/develop-templates#nix-config` | NixOS, nix-darwin, and Home Manager configs with ISO installer images |
| `nix flake init -t github:nixcafe/develop-templates#colmena-config` | `nix-config` plus Colmena deployment |
| `nix flake init -t github:nixcafe/develop-templates#secrets` | age secrets with ragenix, YubiKey keys, and an `update-secrets` app |
| `nix flake init -t github:nixcafe/develop-templates#purr` | Minimal purr flake using `mkFlake` |
| `nix flake init -t github:nixcafe/develop-templates#purr-flake-parts` | Minimal purr flake using flake-parts |

Each template prints the commands it supports after `nix flake init`.

## How it works

Each directory under `templates/` is one template. purr reads `templates/<name>/default.nix` and exposes it as `templates.<name>`.

Eleven templates point at a source repo under [nixcafe-develop](https://github.com/nixcafe-develop), pulled in as a non-flake input:

```nix
# templates/node/default.nix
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
```

`purr` and `purr-flake-parts` copy `template/default` and `template/flake-parts` from the purr input.

```text
flake.nix           inputs, mkFlake call, and formatter
templates/<name>/   one template per directory
shells/default/     dev shell
checks/git-hooks/   nixfmt, deadnix, and statix hooks
```

## Adding a template

1. Create the source repo under `nixcafe-develop`.
2. Add a `templates-<name>` input with `flake = false` to `flake.nix`.
3. Add `templates/<name>/default.nix`.
4. Run `nix flake lock` and `nix flake check`.
5. Add a row to the table above.

## Development

```bash
nix develop        # nixfmt, deadnix, statix, and the pre-commit hook
nix fmt            # format every Nix file
nix flake check    # run the hooks and evaluate every template
```

## License

[CC0 1.0 Universal](LICENSE)
