(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), coq/src/putnam_1966_b2.v, under the MIT License. Vendored by Thesis as Putnam1966B2: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
From mathcomp Require Import all_ssreflect all_algebra.
From mathcomp Require Import classical_sets.

Set Implicit Arguments.
Unset Strict Implicit.
Unset Printing Implicit Defensive.

Local Open Scope ring_scope.
Local Open Scope classical_set_scope.

Theorem putnam_1966_b2
    (S : int -> set int := fun n => [set i | n <= i <= n + 9])
    : forall n : int, n > 0 -> (exists k : int, k \in S n /\ (forall m : int, m \in S n ->  k <> m -> gcdz m k = 1)).
Proof. Admitted.
