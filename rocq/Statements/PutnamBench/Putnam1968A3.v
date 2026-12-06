(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), coq/src/putnam_1968_a3.v, under the MIT License. Vendored by Thesis as Putnam1968A3: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
From mathcomp Require Import all_algebra all_ssreflect.
From mathcomp Require Import classical_sets cardinality.

Set Implicit Arguments.
Unset Strict Implicit.
Unset Printing Implicit Defensive.

Local Open Scope classical_set_scope.
Local Open Scope card_scope.

Theorem putnam_1968_a3
    (A : finType) :
    exists (n : nat) (s : nat -> (set A)),
        s 0 = set0 /\ 
        (forall (t : set A), exists! i, i < (\prod_(0 <= i < n) 2) /\ s i = t) /\
        (forall i, i + 1 < \prod_(0 <= i < n) 2 -> ((s i) `\` (s (i + 1))) `|` ((s (i + 1)) `\` (s i)) #= [set: 'I_1]).
Proof. Admitted.
