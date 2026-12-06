(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), coq/src/putnam_1971_a6.v, under the MIT License. Vendored by Thesis as Putnam1971A6: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
From mathcomp Require Import all_algebra all_ssreflect.
From mathcomp Require Import reals exp sequences topology.

Set Implicit Arguments.
Unset Strict Implicit.
Unset Printing Implicit Defensive.

Local Open Scope ring_scope.

Parameter R : realType.
Theorem putnam_1971_a6
    (c : R)
    (hc : forall n : int, n > 0 -> exists m : int, expR (c * ln n%:~R) = m%:~R)
    : exists m : int, m >= 0 /\ c = m%:~R.
Proof. Admitted.
