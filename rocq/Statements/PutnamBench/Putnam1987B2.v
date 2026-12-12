(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), coq/src/putnam_1987_b2.v, under the MIT License. Vendored by Thesis as Putnam1987B2: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
Require Import Binomial Reals Coquelicot.Coquelicot.
Theorem putnam_1987_b2
    : forall (n r s: nat), ge n (r + s) -> 
    sum_n (fun i => Binomial.C s i / Binomial.C n (r + i)) s = (INR n + 1)/((INR n + 1 - INR s) * Binomial.C (n - s) r).
Proof. Admitted.
