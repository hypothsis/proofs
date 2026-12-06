(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), coq/src/putnam_2018_a5.v, under the MIT License. Vendored by Thesis as Putnam2018A5: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
Require Import Reals Coquelicot.Derive.
Open Scope R_scope.
Theorem putnam_2018_a5
    (f: R -> R)
    (h0 : f 0 = 0)
    (h1 : f 1 = 1)
    (hpos : forall x : R, f x >= 0)
    (hf : forall x : R, forall n : nat, ex_derive_n f n x)
    : exists (n : nat) (x : R), gt n 0 /\ Derive_n f n x < 0.
Proof. Admitted.
