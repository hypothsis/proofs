(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), coq/src/putnam_1972_a1.v, under the MIT License. Vendored by Thesis as Putnam1972A1: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
From mathcomp Require Import all_algebra all_ssreflect.

Set Implicit Arguments.
Unset Strict Implicit.
Unset Printing Implicit Defensive.

Local Open Scope ring_scope.

Theorem putnam_1972_a1
    (n : nat)
    (hn : gt n 0)
    (fourAP : int -> int -> int -> int -> Prop := fun n1 n2 n3 n4 : int => (n4-n3 = n3-n2 /\ n3-n2 = n2-n1))
    : ~(exists r : nat, gt r 0 /\ le (r + 3) n /\ fourAP (binomial n r) (binomial n (r+1)) (binomial n (r+2)) (binomial n (r+3))).
Proof. Admitted.
