(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), coq/src/putnam_2008_b6.v, under the MIT License. Vendored by Thesis as Putnam2008B6: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
Require Import Ensembles Finite_sets Reals. From mathcomp Require Import div fintype seq ssrbool perm.
Theorem putnam_2008_b6
    (n k : nat)
    (hn : n > 0)
    (hk : k > 0)
    (klimited : {perm 'I_n} -> Prop := fun sigma => forall (i: 'I_n), Rle (Rabs (INR (nat_of_ord (sigma i)) - INR i)) (INR k))
    (E : Ensemble {perm 'I_n} := fun p =>  klimited p)
    : (exists (sz: nat), cardinal {perm 'I_n} E sz /\ Nat.odd sz) <-> n mod (2 * k + 1) = 0 \/ n mod (2 * k + 1) = 1.
Proof. Admitted.
