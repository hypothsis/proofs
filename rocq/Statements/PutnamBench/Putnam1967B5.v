(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), coq/src/putnam_1967_b5.v, under the MIT License. Vendored by Thesis as Putnam1967B5: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
From mathcomp Require Import all_ssreflect all_algebra.
From mathcomp Require Import reals.

Set Implicit Arguments.
Unset Strict Implicit.
Unset Printing Implicit Defensive.

Local Open Scope ring_scope.

Parameter R : realType.
Theorem putnam_1967_b5
    (f : nat -> R := fun n => \sum_(0 <= i < n) ((binomial (n + i - 1) i)%:R / (2 ^+ (n + i))))
    : forall n, gt n 0 -> 1%R/2 = f n.
Proof. Admitted.
