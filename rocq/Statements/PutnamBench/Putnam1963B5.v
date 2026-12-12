(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), coq/src/putnam_1963_b5.v, under the MIT License. Vendored by Thesis as Putnam1963B5: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
From mathcomp Require Import all_algebra all_ssreflect.
From mathcomp Require Import reals sequences normedtype topology.
From mathcomp Require Import classical_sets.
Import numFieldNormedType.Exports.

Set Implicit Arguments.
Unset Strict Implicit.
Unset Printing Implicit Defensive.

Local Open Scope ring_scope.
Local Open Scope classical_set_scope.

Parameter R : realType.
Theorem putnam_1963_b5
    (a : int -> R)
    (haineq : forall n : int, (n >= 1) -> forall k : int, ((n <= k <= 2 * n)) -> (0 <= a k <= 100 * a n))
    (haseries : exists S : R, (fun N : nat => \sum_(0 <= n < N) a n) @ \oo --> S)
    : (fun n : nat => n%:R * a n) @ \oo --> 0.
Proof. Admitted.
