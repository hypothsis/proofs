# The Rocq project

Rocq proofs for the board, beside the Lean project at the repository's root. `_CoqProject` maps `Statements`, `Proofs`, and `Checks` (written by the checker) to their folders; `libraries.json` names the Rocq release and the libraries the checker's image pins, which every verdict records.

`Statements/PutnamBench` holds PutnamBench's Rocq statements of the Putnam problems that need no answer filled in (MIT License, its LICENSE beside them), one module per problem, comments removed, each theorem `Admitted` so it is stated and never proved. A proof is `Proofs/Unit<N>.v`; it counts only when it is the only file its pull request adds, admits and assumes nothing, compiles, has exactly the posted statement's type, rests on no assumption beyond the classical axioms and the statement's own variables, and coqchk accepts it.

To check a proof locally with Rocq 8.18 and the libraries above installed: `python3 check_rocq.py --project <this repository> --unit <N> --statement-key <key> --statements <the desk's export>`, or `thsis.sh check <N>`.
