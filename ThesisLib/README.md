# ThesisLib

Definitions that Thesis's statements need and that Mathlib does not have yet, maintained by Thesis on the Mathlib the board pins. It is a layer on upstream, not a fork: Mathlib, CSLib, and PhysLib are used as published, and anything here is meant to move upstream and be deleted.

| Module | Defines | Used by |
| --- | --- | --- |
| `ThesisLib.Graph.Connectivity` | `ThesisLib.IsKConnected`, vertex connectivity | Thomassen's chord and line-graph conjectures, Fleischner, Lovász path removal |
| `ThesisLib.Graph.Minor` | `ThesisLib.HasCliqueMinor` | Hadwiger's conjecture |
| `ThesisLib.Digraph.Cycle` | `ThesisLib.IsDirectedCycle` | Caccetta–Häggkvist, Bermond–Thomassen, Hoàng–Reed, Chudnovsky–Seymour–Sullivan |
| `ThesisLib.Multigraph.Flow` | `cut`, `Bridgeless`, `EdgeConnected`, `HasNowhereZeroFlow` in `ThesisLib.Multigraph` | Tutte's 3-flow and 5-flow conjectures, Jain's unit vector flow conjecture |

## Rules

- A definition belongs here when a statement needs it, Mathlib (and CSLib or PhysLib, where a statement uses them) does not have it, and more than one statement would otherwise define it. A definition only one statement uses may stay in that statement's file.
- A definition is part of every statement that uses it, so it is reviewed the way a statement is: a person checks that it says what the mathematics means before any statement using it is posted. Changing a definition changes those statements; their reviews are redone.
- Everything is in the `ThesisLib` namespace, so a later Mathlib with the same names never clashes.
- Each module's header says where its definitions belong upstream. When upstream has one, the statements switch to it at the next Mathlib pin, and the definition here is deleted.
- Lemmas worth sharing between proofs may be added too, proved without `sorry`, under the same rules the checker applies to proofs.

## Where it lives

The source of record is the checker's template (`checker/template/ThesisLib`), next to the vendored statements, and it is copied to the proofs repository with them (`rsync -a --delete checker/template/ThesisLib/ proofs/ThesisLib/`, and `ThesisLib.lean`). Proofs may import it: the checker allows `ThesisLib` imports. A contribution is a pull request to the proofs repository that changes only `ThesisLib/`; it is not a unit submission and earns no points; a person reviews it, merges it, and copies it back to the template.
