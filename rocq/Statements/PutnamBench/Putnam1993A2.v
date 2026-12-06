(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), coq/src/putnam_1993_a2.v, under the MIT License. Vendored by Thesis as Putnam1993A2: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
Require Import Reals Coquelicot.Coquelicot.
Open Scope R.
Theorem putnam_1993_a2 
    (x : nat -> R)
    (xnonzero : forall n : nat, x n <> 0)
    (hx : forall n : nat, ge n 1 -> pow (x n) 2 - x (pred n) * x (S n) = 1)
    : exists a : R, forall n : nat, ge n 1 -> x (S n) = a * x n - x (pred n).
Proof. Admitted.
