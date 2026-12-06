(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), coq/src/putnam_1988_a5.v, under the MIT License. Vendored by Thesis as Putnam1988A5: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
Require Import Basics Reals.
Open Scope R.
Theorem putnam_1988_a5
    : exists! (f: R -> R), 
    (forall (x: R), x <= 0 -> f x = 0) /\
    forall (x: R), x > 0 -> 
    (f x > 0 /\ (compose f f) x = 6 * x - f x).
Proof. Admitted.
