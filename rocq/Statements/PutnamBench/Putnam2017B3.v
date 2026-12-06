(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), coq/src/putnam_2017_b3.v, under the MIT License. Vendored by Thesis as Putnam2017B3: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
Require Import Reals Coquelicot.Series.
Open Scope R_scope.
Theorem putnam_2017_b3
    (c : nat -> R)
    (hc : forall n, c n = 0 \/ c n = 1)
    : Series (fun n => c n * (2/3)^n) = 3/2 -> (~ exists a b: Z, b <> 0%Z /\ (Series (fun n => c n * (1/2)^n)) = IZR a / IZR b).
Proof. Admitted.
