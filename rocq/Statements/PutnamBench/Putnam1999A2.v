(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), coq/src/putnam_1999_a2.v, under the MIT License. Vendored by Thesis as Putnam1999A2: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
From mathcomp.analysis Require Import reals. From mathcomp Require Import ssrnat ssrnum ssralg fintype poly.
Open Scope ring_scope.
Theorem putnam_1999_a2
    (R : realType)
    (p : {poly R})
    (hpos : forall x, (p.[x] >= 0) = true)
    : exists (k : nat) (f : nat -> {poly R}), p = \sum_(i < k) ((f i)*(f i)).
Proof. Admitted.
