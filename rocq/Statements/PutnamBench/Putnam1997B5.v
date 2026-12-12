(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), coq/src/putnam_1997_b5.v, under the MIT License. Vendored by Thesis as Putnam1997B5: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
Require Import Nat.
Theorem putnam_1997_b5
    (tetration := fix tetration' (b m: nat) : nat :=
      match m with
      | O => 1
      | S m' => b ^ (tetration' b m')
    end)
    (n : nat)
    (hn : n >= 2)
    : (tetration 2 n) mod n = (tetration 2 (n-1)) mod n.
Proof. Admitted.
