(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), coq/src/putnam_2000_b4.v, under the MIT License. Vendored by Thesis as Putnam2000B4: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
Require Import Reals Coquelicot.Coquelicot.
Theorem putnam_2000_b4
    (f : R -> R)
    (hf : forall x : R, f (2*x*x-1) = 2*x*(f x))
    (f_cont : continuity f)
    : forall x : R, -1 <= x <= 1 -> f x = 0. 
Proof. Admitted.
