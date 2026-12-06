(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), coq/src/putnam_1962_a4.v, under the MIT License. Vendored by Thesis as Putnam1962A4: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
From mathcomp Require Import all_ssreflect ssrnum ssralg.
From mathcomp Require Import reals derive normedtype topology sequences.
From mathcomp Require Import classical_sets.
Import numFieldNormedType.Exports.

Set Implicit Arguments.
Unset Strict Implicit.
Unset Printing Implicit Defensive.

Local Open Scope ring_scope.

Parameter R : realType.
Theorem putnam_1962_a4
    (f : R -> R)
    (a b : R)
    (hfdiff : forall x : R, differentiable f x /\ differentiable f^`() x)
    (hfabs : forall x : R, (a <= x <= b) -> `| f x | <= 1)
    (hfppabs : forall x : R, (a <= x <= b) -> `| f^`(2) x | <= 1)
    (hlen2 : b - a >= 2)
    : forall x : R, (a <= x <= b) -> `| f^`() x | <= 2.
Proof. Admitted.
