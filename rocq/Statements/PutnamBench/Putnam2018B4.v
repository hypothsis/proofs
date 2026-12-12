(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), coq/src/putnam_2018_b4.v, under the MIT License. Vendored by Thesis as Putnam2018B4: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
From mathcomp Require Import all_algebra all_ssreflect.
From mathcomp Require Import reals trigo.

Set Implicit Arguments.
Unset Strict Implicit.
Unset Printing Implicit Defensive.

Local Open Scope ring_scope.

Parameter R : realType.
Theorem putnam_2018_b4
    (a : R)
    (x : nat -> R)
    (hx0 : x 0%nat = 1)
    (hx1 : x 1%nat = a /\ x 2%nat = a)
    (hxn : forall n : nat, ge n 2 -> x (n.+1) = 2 * (x n) * (x n.-1) - (x n.-2))
    : (exists n : nat, x n = 0) -> exists c : nat, (gt c 0) /\ (forall n : nat, x (Nat.add n c) = x n).
Proof. Admitted.
