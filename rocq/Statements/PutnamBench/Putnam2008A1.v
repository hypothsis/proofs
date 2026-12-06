(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), coq/src/putnam_2008_a1.v, under the MIT License. Vendored by Thesis as Putnam2008A1: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
Require Import Reals Coquelicot.Coquelicot.
Theorem putnam_2008_a1
    (f : R -> R -> R)
    (hf : forall (x y z: R), f x y + f y z + f z x = 0)
    : exists (g: R -> R), forall (x y: R), f x y = g x - g y.
Proof. Admitted.
