(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), coq/src/putnam_1972_b3.v, under the MIT License. Vendored by Thesis as Putnam1972B3: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
From mathcomp Require Import fingroup.
Open Scope group_scope.

Parameter T : finGroupType.
Theorem putnam_1972_b3
    (G : {group T})
    (A B : T)
    (hab : A * B * A = B * A ^+ 2 * B /\ A ^+ 3 = 1 /\ exists n : nat, n > 0 /\ B ^+ (2*n - 1) = 1)
    : (B = 1).
Proof. Admitted.
