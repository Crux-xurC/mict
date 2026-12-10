# mict

**Observe. Compute. Compose.** A modular, observable local development environment.

mict installs a set of independently developed tools as one, with Nix, at versions checked together:

| Component | What it does | In mict now |
|---|---|---|
| [Poca](https://github.com/Crux-xurC/poca) | A local-only browser window; starts and stops the services | yes |
| [witness](https://github.com/Crux-xurC/witness) | Starts the applications it is given; records and sends out their runs, output and files | yes |
| [tezcatl](https://github.com/Crux-xurC/tezcatl) | The development environment in Poca: panels, editing, the relay | yes |
| [Xipe Totec](https://github.com/Crux-xurC/xipe_totec) | A project's functions as tables, evaluated | yes |
| [embody](https://github.com/Crux-xurC/embody) | The seams Xipe Totec loads into a project's REPL | yes (`xipe` is given its place) |
| [emacs-vent](https://github.com/Crux-xurC/emacs-vent) | Emacs' connection to tezcatl | no: your Emacs and its packages are yours |
| [forbidden](https://github.com/Crux-xurC/forbidden), [Citlalpol](https://github.com/Crux-xurC/Citlalpol), [zoozve](https://github.com/Crux-xurC/zoozve) | Isolation, network policy, local forwarding | yes |

The repositories stay independent; mict only pins them (`flake.lock`) and puts them together. It runs no daemon of its own and
reimplements nothing. Without Nix: [tezcatlipoca](https://github.com/Crux-xurC/tezcatlipoca).

## Use

Linux x86_64 with Nix (flakes).

```sh
nix profile add github:Crux-xurC/mict
mict check      # what this machine lacks (optional tools are said as optional), who holds the ports
mict version    # the commit of every component in this build
mict setup      # the rows of Poca's box for tezcatl, Xipe Totec, witness and Citlalpol, to paste into ~/.config/poca/box.json
mict start      # open Poca
```

`poca`, `tezcatl`, `xipe`, `witness`, `citl`, `forbidden` and `zoozve` are on `PATH` too. mict writes nothing of yours: `mict setup`
prints the rows, you paste them. Each tool keeps its state in your XDG directories (`~/.config/tezcatl/`, `~/.local/share/xipe_totec/`,
`~/.local/state/…`).

What is made and what is planned: [docs/scope.md](docs/scope.md).
