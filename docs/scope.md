# Scope

## Promised

- **One nixpkgs for every component** (`follows`). *The Elixir/OTP and C libraries of components that run side by side are the same
  build.*
- **`flake.lock` pins every component**; an update is a change of the lock. *What was checked together is what is installed.*
- **mict writes nothing into the store or the components' directories**; their state is in the person's XDG directories. *A Nix
  package is read only.*
- **Tools the panels call (ripgrep, git, language servers, Emacs, and tmux for `witness tui`) are the person's own**: `mict check` says which are missing. *People
  without Nix already have theirs, and mict does not choose versions of a person's editor tools.*

## Outside the promises

- Only Linux x86_64.
- Updating the package does not restart what runs: restart Poca.

## Planned

- tezcatl, Xipe Totec, embody, emacs-vent, forbidden, Citlalpol and zoozve as inputs (each needs a package that runs from the store
  first; Xipe Totec and tezcatl must keep their state outside their directories).
- `mict setup`: Poca's box rows (tezcatl, Xipe Totec, witness, Emacs), keeping a person's own rows and a backup.
- Update candidates from the components' repositories, built and tested together before the lock changes (GitHub Actions).
- Smaller outputs (CLI only, without Poca) for people who do not need CEF.
