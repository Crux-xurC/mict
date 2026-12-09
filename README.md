# mict

**Observe. Compute. Compose.** A modular, observable local development environment.

mict installs a set of independently developed tools as one, with Nix, at versions checked together:

| Component | What it does | In mict now |
|---|---|---|
| [Poca](https://github.com/Crux-xurC/poca) | A local-only browser window; starts and stops the services | yes |
| [witness](https://github.com/Crux-xurC/witness) | Starts the applications it is given; records and sends out their runs, output and files | yes |
| [tezcatl](https://github.com/Crux-xurC/tezcatl) | The development environment in Poca: panels, editing, the relay | planned |
| [Xipe Totec](https://github.com/Crux-xurC/xipe_totec) | A project's functions as tables, evaluated | planned |
| [embody](https://github.com/Crux-xurC/embody), [emacs-vent](https://github.com/Crux-xurC/emacs-vent) | Evaluation helpers; Emacs connection | planned |
| [forbidden](https://github.com/Crux-xurC/forbidden), [Citlalpol](https://github.com/Crux-xurC/Citlalpol), [zoozve](https://github.com/Crux-xurC/zoozve) | Isolation, network policy, local forwarding | planned |

The repositories stay independent; mict only pins them (`flake.lock`) and puts them together. It runs no daemon of its own and
reimplements nothing. Without Nix: [tezcatlipoca](https://github.com/Crux-xurC/tezcatlipoca).

## Use

Linux x86_64 with Nix (flakes).

```sh
nix profile add github:Crux-xurC/mict
mict check      # what this machine lacks (optional tools are said as optional), who holds the ports
mict version    # the commit of every component in this build
mict start      # open Poca
```

`poca` and `witness` are on `PATH` too.

What is made and what is planned: [docs/scope.md](docs/scope.md).
