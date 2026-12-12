(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), coq/src/putnam_1976_b6.v, under the MIT License. Vendored by Thesis as Putnam1976B6: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
From mathcomp Require Import all_algebra all_ssreflect.

Set Implicit Arguments.
Unset Strict Implicit.
Unset Printing Implicit Defensive.

Local Open Scope nat_scope.

Theorem putnam_1976_b6
(sigma : nat -> int := fun N => \sum_(d <- divisors N) d)
: forall N : nat, sigma N = (N.*2 + 1) -> (exists m : nat, odd m = true /\ N = m ^ 2).
Proof. Admitted.
