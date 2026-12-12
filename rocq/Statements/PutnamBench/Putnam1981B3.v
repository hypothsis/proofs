(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), coq/src/putnam_1981_b3.v, under the MIT License. Vendored by Thesis as Putnam1981B3: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
Require Import Nat ZArith Znumtheory. From mathcomp Require Import div.
Open Scope nat_scope.
Theorem putnam_1981_b3
    : ~ exists (N: nat),
    forall (n: nat), 
    (forall (p: nat), prime (Z.of_nat p) /\ p %| pow n 2 + 3 = true -> exists (m: nat), p %| pow m 2 + 3 = true /\ pow m 2 < n) ->
    n < N.
Proof. Admitted.
