(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), coq/src/putnam_1999_b4.v, under the MIT License. Vendored by Thesis as Putnam1999B4: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
Require Import Reals Coquelicot.Derive.
Open Scope R_scope.
Theorem putnam_1999_b4
    (f: R -> R)
    (f_cont : (forall n : nat, (le 1 n /\ le n 3) -> (forall x : R, ex_derive_n f n x)) /\ continuity (Derive_n f 3))
    (f_pos : forall (x: R), f x > 0 /\ (Derive_n f 1) x > 0 /\ (Derive_n f 2) x > 0 /\ (Derive_n f 3) x > 0)
    (hf : forall (x: R), (Derive_n f 3) x <= f x)
    : forall (x: R), (Derive_n f 1) x < 2 * f x.
Proof. Admitted.
