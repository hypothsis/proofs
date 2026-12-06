(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), coq/src/putnam_1978_a5.v, under the MIT License. Vendored by Thesis as Putnam1978A5: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
From mathcomp Require Import all_algebra all_ssreflect.
From mathcomp Require Import reals trigo.

Set Implicit Arguments.
Unset Strict Implicit.
Unset Printing Implicit Defensive.

Local Open Scope ring_scope.

Parameter R : realType.
Theorem putnam_1978_a5
    (A : seq R)
    (hanemp : gt (size A) 0)
    (ha : all (fun x => 0 < x < pi) A)
    (mu : R := \sum_(a <- A) (a / (size A)%:R))
    : \prod_(a <- A) ((sin a)/a) <= (sin mu / mu) ^+ (size A).
Proof. Admitted.
