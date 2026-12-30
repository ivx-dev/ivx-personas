# ivx-personas

Who can stand in for Nina in the car, each a plugin of its own that a person installs from the car's Settings: another face, voice and
character, and a name that wakes it. Nina's rules and everything she may do stay hers. A package is files alone and fits every car.

| Folder | Id | Who | Face | Wake word |
|---|---|---|---|---|
| `persona-elio` | 7 | unhurried, gently teasing | slopcore.fun MODEL 07: free with credit | CC BY-NC-SA 4.0 |
| `persona-juliette` | 8 | bright, quick, a planner | slopcore.fun MODEL 03: free with credit | CC BY-NC-SA 4.0 |
| `persona-silas` | 9 | few words, a calm lookout | slopcore.fun MODEL 02: free with credit | CC BY-NC-SA 4.0 |
| `persona-solenne` | 10 | a soft and exact listener | solenne.gallery: CC0 1.0 | CC BY-NC-SA 4.0 |
| `persona-teodor` | 11 | the kind neighbour who fixes things | slopcore.fun MODEL 10: free with credit | CC BY-NC-SA 4.0 |

`NOTICE` and each folder's `CREDIT.md` have the terms.

## A new person

1. Take an id from IVX's ledger (ivx `manifests/addresses.yaml`).
2. Write the folder. What is in it, the packer and what the check refuses is one page: nina-car's
   [`core/carcore/personapack/PACKAGE.md`](https://github.com/ivx-dev/nina-car/blob/main/core/carcore/personapack/PACKAGE.md).
   The packer writes the car's folder, with the id and the small picture; that is what is kept here:
   `go run ./cmd/nina-car-persona-pack ID SRC /path/to/ivx-personas/persona-NAME` (in nina-car's `core/`).
3. Its row above, its lines in `NOTICE`. Never a real person's face, name or voice.
4. Commit it to `main`. No car needs new software for it.

A change of a person is a higher `version` in its `plugin.yaml`.

## A package

This repository holds the source. A fleet packs a person itself and publishes the package to its own depot, the store on its ground
station from which its cars take plugins: [theia-depot, `docs/depot.md`](https://github.com/perotheia/theia-depot/blob/main/docs/depot.md).

With nina-car and ivx-hmi beside this folder:

```sh
packaging/package.sh persona-elio ../nina-car ../ivx-hmi OUT
```

It checks the folder and packs it, for every machine. What comes out is not signed: the fleet's release key signs it when it is published.
