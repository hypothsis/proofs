(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), coq/src/putnam_1966_b6.v, under the MIT License. Vendored by Thesis as Putnam1966B6: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
From mathcomp Require Import all_ssreflect ssrnum ssralg.
From mathcomp Require Import reals exp sequences derive topology normedtype.
From mathcomp Require Import classical_sets cardinality.
Import numFieldNormedType.Exports.

Set Implicit Arguments.
Unset Strict Implicit.
Unset Printing Implicit Defensive.

Local Open Scope ring_scope.
Local Open Scope classical_set_scope.

Parameter R : realType.
Theorem putnam_1966_b6
    (y : R -> R)
    (hy : forall x : R, differentiable y x /\ differentiable (y^`()) x)
    (diffeq : forall x : R, y^`(2) x + y x * expR x = 0)
    : exists r s N : R, forall x : R, x > N -> r <= y x <= s.
Proof. Admitted.
