(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), coq/src/putnam_1964_b3.v, under the MIT License. Vendored by Thesis as Putnam1964B3: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
From mathcomp Require Import all_ssreflect all_algebra.
From mathcomp Require Import reals sequences normedtype topology.
From mathcomp Require Import classical_sets.
Import numFieldNormedType.Exports.

Set Implicit Arguments.
Unset Strict Implicit.
Unset Printing Implicit Defensive.

Local Open Scope ring_scope.
Local Open Scope classical_set_scope.

Parameter R : realType.
Theorem putnam_1964_b3
    (f : R -> R)
    (hf : continuous f /\ forall alpha : R, alpha > 0 -> 
        (fun n : nat => f (n%:R * alpha)) @ \oo --> 0)
    : f @ (filter_from setT (fun N => [set n | (N <= n)%R])) --> 0.
Proof. Admitted.
