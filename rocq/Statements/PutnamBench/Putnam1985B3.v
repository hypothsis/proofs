(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), coq/src/putnam_1985_b3.v, under the MIT License. Vendored by Thesis as Putnam1985B3: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
Require Import Nat Ensembles Finite_sets.
Theorem putnam_1985_b3
    (a : nat -> nat -> nat)
    (apos : forall m n : nat, a m n > 0)
    (ha : forall k : nat, k > 0 -> cardinal (nat * nat) (fun t => let (m, n) := t in m > 0 /\ n > 0 /\ a m n = k) 8)
    : exists m n : nat, m > 0 /\ n > 0 /\ a m n > m * n.
Proof. Admitted.
