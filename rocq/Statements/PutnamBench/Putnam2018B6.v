(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), coq/src/putnam_2018_b6.v, under the MIT License. Vendored by Thesis as Putnam2018B6: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
Require Import Nat List Ensembles Finite_sets Reals.
Theorem putnam_2018_b6
    (E: Ensemble (list nat) := fun l => length l = 2018 /\ 
        forall (n: nat), (List.In n l) -> (n = 1 \/ n = 2 \/ n = 3 \/ n = 4 \/ n = 5 \/ n = 6 \/ n = 10) /\
        fold_left Nat.add l 0 = 3860
    )
    (n : nat)
    : cardinal (list nat) E n -> Rle (INR n) (Rmult (Rpower 2 3860) (Rpower (Rdiv (INR 2018) (INR 2048)) 2018)).
Proof. Admitted.
