(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), coq/src/putnam_1977_a5.v, under the MIT License. Vendored by Thesis as Putnam1977A5: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
From mathcomp Require Import all_algebra all_ssreflect.

Set Implicit Arguments.
Unset Strict Implicit.
Unset Printing Implicit Defensive.

Local Open Scope nat_scope.

Theorem putnam_1977_a5
    (p n m : nat)
    (hp : prime p)
    (hmgen : ge m n)
    : 'C(mult p m, mult p n) = 'C(m, n) %[mod p].
Proof. Admitted.
