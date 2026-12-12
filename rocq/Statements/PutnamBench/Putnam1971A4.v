(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), coq/src/putnam_1971_a4.v, under the MIT License. Vendored by Thesis as Putnam1971A4: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
Require Import Nat Reals Coquelicot.Coquelicot.
Theorem putnam_1971_a4
    (epsilon : R)
    (hepsilon : 0 < epsilon < 1)
    (P : nat -> (R * R) -> R := fun n '(x, y) => (x + y)^n * (x^2 - (2 - epsilon)*x*y + y^2))
    : exists N : nat, forall n : nat, ge n N -> (exists (k : nat) (coeff : (nat * nat) -> R), 
        (forall i : nat * nat, coeff i >= 0) /\ (forall x : R * R, P n x = sum_n (fun i => sum_n (fun j => (coeff (i,j)) * (fst x)^i * (snd x)^j) k) k)).
Proof. Admitted.
