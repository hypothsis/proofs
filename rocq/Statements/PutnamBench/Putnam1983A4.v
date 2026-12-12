(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), coq/src/putnam_1983_a4.v, under the MIT License. Vendored by Thesis as Putnam1983A4: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
Require Import Binomial Reals Coquelicot.Coquelicot.
Open Scope nat_scope.
Theorem putnam_1983_a4
    (k : nat)
    (kpos : k > 0)
    (m : nat := 6 * k - 1)
    (s : R := sum_n_m (fun j => Rmult ((-1) ^ (j + 1)) (Binomial.C m (3 * j - 1))) 1 (2*k - 1))
    : s <> R0.
Proof. Admitted.
