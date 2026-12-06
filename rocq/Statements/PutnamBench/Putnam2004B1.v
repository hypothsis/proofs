(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), coq/src/putnam_2004_b1.v, under the MIT License. Vendored by Thesis as Putnam2004B1: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
Require Import Nat Reals QArith Coquelicot.Coquelicot.
Theorem putnam_2004_b1
    (c : nat -> Z)
    (n : nat)
    (r : Q)
    (Preq0 : sum_n (fun i => IZR (c i) * (Q2R r) ^ i) n = 0)
    : forall i : nat, lt i n -> exists m : Z, IZR m = sum_n (fun j => IZR (c (sub n j)) * (Q2R r) ^ (i + 1 - j)) i. 
Proof. Admitted.
