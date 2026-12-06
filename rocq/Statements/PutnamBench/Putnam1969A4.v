(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), coq/src/putnam_1969_a4.v, under the MIT License. Vendored by Thesis as Putnam1969A4: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
From mathcomp Require Import all_algebra all_ssreflect.
From mathcomp Require Import reals exp sequences topology normedtype measure lebesgue_measure lebesgue_integral.
From mathcomp Require Import classical_sets.
Import numFieldNormedType.Exports.
Import Order.TTheory GRing.Theory Num.Theory.

Set Implicit Arguments.
Unset Strict Implicit.
Unset Printing Implicit Defensive.

Local Open Scope ring_scope.
Local Open Scope classical_set_scope.

Parameter R : realType.
Definition mu := [the measure _ _ of @lebesgue_measure R].
Theorem putnam_1969_a4
    (f : nat -> R := fun n => \sum_(1 <= i < n.+1) ((-1)^(i.+1) / ((i%:R) ^+ i)))
    : f @ \oo --> (\int[mu]_(x in [set t : R | 0 < t < 1]) (expR (x * ln x))).
Proof. Admitted.
