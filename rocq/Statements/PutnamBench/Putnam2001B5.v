(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), coq/src/putnam_2001_b5.v, under the MIT License. Vendored by Thesis as Putnam2001B5: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
Require Import Reals Coquelicot.Coquelicot.
Theorem putnam_2001_b5
    (a b: R) 
    (g: R -> R)
    (hab : 0 < a < 1/2 /\ 0 < b < 1/2)
    (gcont : continuity g)
    (hg : forall (x: R), g (g x) = a * g x + b * x)
    : exists c : R, forall x : R, g x = c * x.
Proof. Admitted.
