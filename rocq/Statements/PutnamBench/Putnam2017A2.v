(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), coq/src/putnam_2017_a2.v, under the MIT License. Vendored by Thesis as Putnam2017A2: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
From mathcomp Require Import all_algebra all_ssreflect.
From mathcomp Require Import reals.

Set Implicit Arguments.
Unset Strict Implicit.
Unset Printing Implicit Defensive.

Local Open Scope ring_scope.

Parameter R : realType.
Theorem putnam_2017_a2
    (Q : nat -> {poly R})
    (hQbase : Q 0%nat = 1%:P /\ Q 1%nat = 'X)
    (hQn : forall n : nat, Q (n.+2) * Q n = Q (n.+1) ^+ 2 - 1%:P)
    (n : nat) (hn : lt 0 n) : 
    exists P : {poly int}, Q n = map_poly intr P.
Proof. Admitted.
