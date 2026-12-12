(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), coq/src/putnam_1967_b4.v, under the MIT License. Vendored by Thesis as Putnam1967B4: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
Require Import ZArith BinInt.

Theorem putnam_1967_b4
    (n : nat)
    (lockers : nat -> nat -> bool)
    (npos : n >= 1)
    (hlockers0 : forall i : nat, 1 <= i <= n -> lockers 0 i = false)
    (hlockersk : forall k i : nat, 1 <= k <= n -> 1 <= i <= n -> ((Nat.divide k i -> lockers k i = negb (lockers (k - 1) i)) /\ (~Nat.divide k i -> lockers k i = lockers (k - 1) i)))
    : (forall i : nat, 1 <= i <= n -> (lockers n i = true <-> exists j : nat, j ^ 2 = i)).
Proof. Admitted.
