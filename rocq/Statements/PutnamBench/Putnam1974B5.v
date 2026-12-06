(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), coq/src/putnam_1974_b5.v, under the MIT License. Vendored by Thesis as Putnam1974B5: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
From mathcomp Require Import all_algebra all_ssreflect.
From mathcomp Require Import reals sequences exp normedtype signed.
Import Order.TTheory GRing.Theory Num.Def Num.Theory.
Import numFieldNormedType.Exports.

Set Implicit Arguments.
Unset Strict Implicit.
Unset Printing Implicit Defensive.

Local Open Scope ring_scope.

Parameter R : realType.
Theorem putnam_1974_b5
    (f : nat -> R := fun n => (\sum_(0 <= i < n.+1) (n%:R) ^ i / ((i`!)%:R)))
    : forall n : nat, f n > (expR n%:R) / 2%R.
Proof. Admitted.
