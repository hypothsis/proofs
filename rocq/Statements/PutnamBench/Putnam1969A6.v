(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), coq/src/putnam_1969_a6.v, under the MIT License. Vendored by Thesis as Putnam1969A6: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
From mathcomp Require Import all_algebra all_ssreflect.
From mathcomp Require Import reals exp sequences topology normedtype.
From mathcomp Require Import classical_sets.
Import numFieldNormedType.Exports.

Set Implicit Arguments.
Unset Strict Implicit.
Unset Printing Implicit Defensive.

Local Open Scope ring_scope.
Local Open Scope classical_set_scope.

Parameter R : realType.
Theorem putnam_1969_a6
    (x : nat -> R)
    (y : nat -> R)
    (hy1 : forall n : nat, ge n 2 -> y n = x (Nat.sub n 1) + 2 * (x n))
    (hy2 : exists c : R, y @ \oo --> c)
    : exists C : R, x @ \oo --> C.
Proof. Admitted.
