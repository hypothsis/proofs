(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), coq/src/putnam_2020_b6.v, under the MIT License. Vendored by Thesis as Putnam2020B6: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
Require Import Reals. From Coquelicot Require Import Coquelicot Hierarchy Rcomplements. 
Open Scope R.
Theorem putnam_2020_b6 
    (A : nat -> R := fun k => (-1)^(Z.to_nat (floor (INR k * (sqrt 2 - 1)))))
    (B : nat -> R := fun n => sum_n_m A 1 n)
    : forall (n: nat), B n >= 0.
Proof. Admitted.
