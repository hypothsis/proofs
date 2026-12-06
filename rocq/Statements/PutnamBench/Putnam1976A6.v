(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), coq/src/putnam_1976_a6.v, under the MIT License. Vendored by Thesis as Putnam1976A6: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
From mathcomp Require Import all_ssreflect ssrnum ssralg.
From mathcomp Require Import reals derive classical_sets normedtype topology boolp.
Import numFieldNormedType.Exports.

Set Implicit Arguments.
Unset Strict Implicit.
Unset Printing Implicit Defensive.

Local Open Scope ring_scope.
Local Open Scope classical_set_scope.

Parameter R : realType.
Theorem putnam_1976_a6
    (f : R -> R)
    (hfdiff : (forall x : R, differentiable f x /\ differentiable f^`() x) /\ continuous f^`(2))
    (hfbd : forall x : R, `|f x| <= 1)
    (hf0 : (f 0) ^+ 2 + (f^`() 0) ^+ 2 = 4)
    : exists y : R, f y + f^`(2) y = 0.
Proof. Admitted.
