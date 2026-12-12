(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), coq/src/putnam_1996_a5.v, under the MIT License. Vendored by Thesis as Putnam1996A5: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
Require Import Binomial Reals Znumtheory Coquelicot.Coquelicot. From mathcomp Require Import div.
Open Scope R.
Theorem putnam_1996_a5 
    (p : nat)
    (hp : prime (Z.of_nat p) /\ gt p 3)
    (k : nat := Z.to_nat (floor (2 * INR p / 3)))
    : exists (m : nat), sum_n_m (fun i => Binomial.C p i) 1 k = INR m * pow (INR p) 2.
Proof. Admitted.
