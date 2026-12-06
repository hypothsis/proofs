(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), coq/src/putnam_1971_b6.v, under the MIT License. Vendored by Thesis as Putnam1971B6: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
From mathcomp Require Import all_ssreflect ssrnum ssralg.
From mathcomp Require Import reals.
Import Order.TTheory GRing.Theory Num.Def Num.Theory.

Set Implicit Arguments.
Unset Strict Implicit.
Unset Printing Implicit Defensive.

Local Open Scope ring_scope.

Parameter R : realType.
Theorem putnam_1971_b6
    (delta : nat -> nat)
    (hdeltamax : forall x : nat, gt x 0 -> (forall t : nat, (t %| x) /\ odd t = true -> le t (delta x)))
    (hdeltasat : forall x : nat, gt x 0 -> ((delta x) %| x) /\ odd (delta x) = true)
    (sumdelta : nat -> R := fun x => \sum_(1 <= i < x.+1) ((delta i)%:R/(i%:R)))
    : forall x : nat, gt x 0 -> `| sumdelta x - 2 * (x%:R/3) | < 1.
Proof. Admitted.
