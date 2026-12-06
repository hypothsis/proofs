(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), coq/src/putnam_2012_a2.v, under the MIT License. Vendored by Thesis as Putnam2012A2: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
Require Import ssreflect.
Theorem putnam_2012_a2
    (S : Type)
    (op : S -> S -> S)
    (is_comm : (S -> S -> S) -> Prop := fun op => forall (x y : S), op x y = op y x)
    (is_assc : (S -> S -> S) -> Prop := fun op => forall (x y z : S), op x (op y z) = op (op x y) z)
    (hop : is_comm op /\ is_assc op)
    (hS : forall x y : S, exists z : S, op x z = y)
    (a b c : S)
    (habc : op a c = op b c)
    : a = b.
Proof. Admitted.
