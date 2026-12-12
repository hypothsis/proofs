(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), coq/src/putnam_2013_a3.v, under the MIT License. Vendored by Thesis as Putnam2013A3: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
Require Import Reals Coquelicot.Coquelicot.
Theorem putnam_2013_a3
    (a: nat -> R)
    (x: R)
    (n: nat)
    (hx : 0 < x < 1)
    (ha : sum_n (fun i => a i / (1 - x ^ (i + 1))) n = 0)
    : exists (y: R), 0 < y < 1 /\ sum_n (fun i => a i * y ^ i) n = 0.
Proof. Admitted.
