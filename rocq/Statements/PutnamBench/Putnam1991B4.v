(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), coq/src/putnam_1991_b4.v, under the MIT License. Vendored by Thesis as Putnam1991B4: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
Require Import Nat Reals ZArith Znumtheory Binomial Coquelicot.Coquelicot.
Theorem putnam_1991_b4
    (p: nat)
    (hp : odd p = true /\ prime (Z.of_nat p)) 
    (expr : R := sum_n (fun j => Binomial.C p j * Binomial.C (p + j) j) p)
    : (floor expr) mod (Z.pow (Z.of_nat p) 2) = Z.add (Z.pow 2 (Z.of_nat p)) 1.
Proof. Admitted.
