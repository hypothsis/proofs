(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), coq/src/putnam_1998_b6.v, under the MIT License. Vendored by Thesis as Putnam1998B6: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
Require Import Reals.
Open Scope Z.
Theorem putnam_1998_b6
    (a b c : Z)
    : exists (n: Z), n > 0 /\ (forall (m : Z), n * n * n + a * n * n + b * n + c <> m * m).
Proof. Admitted.
