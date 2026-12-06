(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), coq/src/putnam_1978_b4.v, under the MIT License. Vendored by Thesis as Putnam1978B4: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
From mathcomp Require Import all_algebra all_ssreflect.
From mathcomp Require Import reals.

Set Implicit Arguments.
Unset Strict Implicit.
Unset Printing Implicit Defensive.

Local Open Scope ring_scope.

Parameter R : realType.
Theorem putnam_1978_b4 
    : forall N : R, exists a b c d : int, (a%:~R) > N /\ (b%:~R) > N /\ (c%:~R) > N /\ (d%:~R) > N /\ a ^+ 2 + b ^+ 2 + c ^+ 2 + d ^+ 2 = a * b * c + a * b * d + a * c * d + b * c * d.
Proof. Admitted.
