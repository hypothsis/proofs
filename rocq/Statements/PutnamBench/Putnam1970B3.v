(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), coq/src/putnam_1970_b3.v, under the MIT License. Vendored by Thesis as Putnam1970B3: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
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
Theorem putnam_1970_b3
    (S : set (R * R))
    (a b : R)
    (hab : a < b)
    (hS : forall s : R * R, s \in S -> a < s.1 < b)
    (hSclosed : closed S)
    : closed [set y : R | exists x : R, (x, y) \in S].
Proof. Admitted.
