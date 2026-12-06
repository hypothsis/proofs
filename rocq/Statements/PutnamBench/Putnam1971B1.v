(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), coq/src/putnam_1971_b1.v, under the MIT License. Vendored by Thesis as Putnam1971B1: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
Require Import Ensembles RelationClasses.
Theorem putnam_1971_b1
    (S : Type)
    (op : S -> S -> S)
    (hself : forall x : S, op x x = x)
    (h2 : forall x y z : S, op (op x y) z = op (op y z) x)
    : (forall x y z : S, op (op x y) z = op x (op y z)) /\ (forall x y : S, op x y = op y x).
Proof. Admitted.
