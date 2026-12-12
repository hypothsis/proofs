(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), coq/src/putnam_1983_a3.v, under the MIT License. Vendored by Thesis as Putnam1983A3: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
From mathcomp Require Import all_algebra all_ssreflect.

Set Implicit Arguments.
Unset Strict Implicit.
Unset Printing Implicit Defensive.

Local Open Scope nat_scope.

Theorem putnam_1983_a3
    (p : nat)
    (F : nat -> nat)
    (poddprime : odd p = true /\ prime p)
    (hF : forall n : nat, F n = \sum_(0 <= i < p-1) ((i.+1) * n ^ i))
    : forall a b : nat, 1 <= a <= p /\ 1 <= b <= p /\ a <> b -> ~ (F a = F b %[mod p]).
Proof. Admitted.
