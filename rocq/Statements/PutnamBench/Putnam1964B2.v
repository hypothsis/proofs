(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), coq/src/putnam_1964_b2.v, under the MIT License. Vendored by Thesis as Putnam1964B2: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
From mathcomp Require Import all_algebra all_ssreflect fintype.
From mathcomp Require Import classical_sets cardinality.

Set Implicit Arguments.
Unset Strict Implicit.
Unset Printing Implicit Defensive.

Local Open Scope classical_set_scope.
Local Open Scope card_scope.

Theorem putnam_1964_b2
    (A : finType)
    (n : nat)
    (npos : gt n 0)
    (hn : [set : A] #= [set : 'I_n])
    (P : set (set A))
    (hPP : forall T U : set A, (T \in P /\ U \in P) -> T `&` U !=set0)
    (hPS : ~exists T : set A, (T \notin P) /\ (forall U : set A, U \in P -> T `&` U !=set0))
    : P #= [set : 'I_(2^(n - 1))].
Proof. Admitted.
