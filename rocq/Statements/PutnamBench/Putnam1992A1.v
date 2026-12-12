(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), coq/src/putnam_1992_a1.v, under the MIT License. Vendored by Thesis as Putnam1992A1: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
Require Import Basics ZArith.
Open Scope Z_scope.
Theorem putnam_1992_a1 
    (f : Z -> Z) 
    : f = (fun n => 1 - n) <-> ((forall n : Z, f (f n) = n) /\ (forall n : Z, f (f (n + 2) + 2) = n) /\ f 0 = 1).
Proof. Admitted.
