(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), coq/src/putnam_1978_b6.v, under the MIT License. Vendored by Thesis as Putnam1978B6: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
From mathcomp Require Import all_algebra all_ssreflect.
From mathcomp Require Import reals.

Set Implicit Arguments.
Unset Strict Implicit.
Unset Printing Implicit Defensive.

Local Open Scope ring_scope.

Parameter R : realType.
Theorem putnam_1978_b6
    (a : nat -> nat -> R)
    (ha : forall i j : nat, 0 <= a i j <= 1)
    (m n : nat)
    (mnpos : ge m 0 /\ ge n 0)
    : (\sum_(1 <= i < m.+1) (\sum_(1 <= j < (m * i).+1) ((a i j) / i%:R))) ^+ 2 <= 2 * (m%:R) * (\sum_(1 <= i < n.+1) (\sum_(1 <= j < (m*i).+1) a i j)).
Proof. Admitted.
