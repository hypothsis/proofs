(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), coq/src/putnam_1974_b3.v, under the MIT License. Vendored by Thesis as Putnam1974B3: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
From mathcomp Require Import all_algebra all_ssreflect.
From mathcomp Require Import reals sequences exp trigo.

Set Implicit Arguments.
Unset Strict Implicit.
Unset Printing Implicit Defensive.

Local Open Scope ring_scope.

Parameter R : realType.
Definition is_rational (x : R) := exists p q : int, q != 0 /\ x = (p%:~R) / (q%:~R).
Theorem putnam_1974_b3
    (a : R)
    (ha : cos (pi * a) = 1/3)
    : ~ is_rational a.
Proof. Admitted.
