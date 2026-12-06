(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), coq/src/putnam_2004_a3.v, under the MIT License. Vendored by Thesis as Putnam2004A3: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
Require Import Reals Coquelicot.Coquelicot.
Theorem putnam_2004_a3
    (u : nat -> R)
    (hubase : u O = 1 /\ u (S O) = 1 /\ u (S (S O)) = 1)
    (hudet : forall n : nat, u n * u (Nat.add n 3) - u (Nat.add n 1) * u (Nat.add n 2) = INR (fact n))
    : forall n : nat, exists m : Z, u n = IZR m.
Proof. Admitted.
