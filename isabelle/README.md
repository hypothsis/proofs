# The Isabelle project

Isabelle/HOL proofs for the board, beside the Lean project at the repository's root, on Isabelle2025 with the distribution's own sessions (HOL-Analysis and its neighbors; no AFP entry yet).

`Statements/PutnamBench` holds PutnamBench's Isabelle statements of the Putnam problems that need no answer filled in (Apache License 2.0, its LICENSE beside them), one theory per problem, comments removed, each theorem ending in `sorry` so it is stated and never proved. A proof is `Proofs/Unit<N>.thy`; it counts only when it is the only file its pull request adds, runs no ML and declares no axiom or oracle, builds with quick-and-dirty mode off for its own proofs, states the same proposition as the original (compared by the checker), and uses no oracle at all.

To check a proof locally with Isabelle2025 installed: `python3 check_isabelle.py --project <this repository> --unit <N> --statement-key <key> --statements <the desk's export>`, or `thsis.sh check <N>`.
