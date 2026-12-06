(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), coq/src/putnam_1967_a1.v, under the MIT License. Vendored by Thesis as Putnam1967A1: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
From mathcomp Require Import all_ssreflect all_algebra.
From mathcomp Require Import reals normedtype trigo.

Set Implicit Arguments.
Unset Strict Implicit.
Unset Printing Implicit Defensive.

Local Open Scope ring_scope.

Parameter R : realType.
Theorem putnam_1967_a1
    (n : nat)
    (hn : gt n 0)
    (a : 'I_n -> R)
    (f : R -> R := fun x : R => \sum_(i : 'I_n) (a i) * sin (i%:R * x))
    (flesin : forall x : R, `|f x| <= `|sin x|)
    : `|\sum_(i : 'I_n) (i%:R * (a i))| <= 1.
Proof. Admitted.
