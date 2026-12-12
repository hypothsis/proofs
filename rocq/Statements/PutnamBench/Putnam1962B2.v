(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), coq/src/putnam_1962_b2.v, under the MIT License. Vendored by Thesis as Putnam1962B2: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
From mathcomp Require Import all_algebra all_ssreflect.
From mathcomp Require Import reals.
From mathcomp Require Import classical_sets.

Set Implicit Arguments.
Unset Strict Implicit.
Unset Printing Implicit Defensive.

Open Scope ring_scope.
Open Scope classical_set_scope.

Parameter R : realType.
Theorem putnam_1962_b2
    : exists f : R -> set nat, forall a b : R, a < b -> f a `<` f b.
Proof. Admitted.
