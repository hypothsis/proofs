(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), coq/src/putnam_1968_b2.v, under the MIT License. Vendored by Thesis as Putnam1968B2: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
From mathcomp Require Import all_algebra all_ssreflect fintype fingroup.
From mathcomp Require Import classical_sets cardinality.

Set Implicit Arguments.
Unset Strict Implicit.
Unset Printing Implicit Defensive.

Open Scope group_scope.
Open Scope classical_set_scope.
Open Scope card_scope.

Theorem putnam_1968_b2
    (G : finGroupType)
    (A : set G)
    (Acard : nat)
    (hA : A #= [set: 'I_Acard] /\ Acard > #|G| ./2)
    : forall g : G, exists x y : G, x \in A /\ y \in A /\ g = x * y.
Proof. Admitted.
