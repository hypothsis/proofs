(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), coq/src/putnam_1972_a2.v, under the MIT License. Vendored by Thesis as Putnam1972A2: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
Require Import Ensembles Reals FinFun.
Theorem putnam_1972_a2
    : (forall (S : Type) (Smul : S -> S -> S), (forall x y : S, (Smul x (Smul x y) = y /\ Smul (Smul y x) x = y)) -> (forall x y : S, Smul x y = Smul y x)) /\
        (exists (S : Type) (Smul : S -> S -> S), (forall x y : S, (Smul x (Smul x y) = y /\ Smul (Smul y x) x = y)) /\ ~(forall x y z : S, Smul x (Smul y z) = Smul (Smul x y) z)).
Proof. Admitted.
