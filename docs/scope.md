# Scope

## Promised

- **One nixpkgs for every component** (`follows`). *The Elixir/OTP and C libraries of components that run side by side are the same
  build.*
- **`flake.lock` pins every component**; an update is a change of the lock. *What was checked together is what is installed.*
- **mict writes nothing into the store or the components' directories**; their state is in the person's XDG directories. *A Nix
  package is read only.*
- **Tools the panels call (ripgrep, git, language servers, Emacs, and tmux for `witness tui`) are the person's own**: `mict check` says which are missing. *People
  without Nix already have theirs, and mict does not choose versions of a person's editor tools.*

- **tezcatl, Xipe Totec, Citlalpol, forbidden, zoozve, witness and Poca as packages from the store**, with embody given to `xipe`
  (`XIPE_TOTEC_EMBODY_DIR`, unless set). *Each runs from the read-only store and keeps its state outside it.*
- **`mict setup` prints Poca's box rows and writes nothing** (crux, 2026-12-10): the profile's paths, so they stay right across updates.
  *`box.json` is the person's own; what goes into it is theirs to paste.*

## Outside the promises

- Only Linux x86_64.
- Updating the package does not restart what runs: restart Poca.
- emacs-vent and Emacs are the person's own: not in mict; Poca's row for Emacs is theirs.

## Planned

- Citlalpol taking forbidden and zoozve as its flake's inputs, for those who install it alone (crux, 2026-12-10: decided at the end;
  within mict they are on `PATH` together).
- Update candidates from the components' repositories, built and tested together before the lock changes (GitHub Actions).
- Smaller outputs (CLI only, without Poca) for people who do not need CEF.
