(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), coq/src/putnam_1997_b2.v, under the MIT License. Vendored by Thesis as Putnam1997B2: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
Require Import Reals Coquelicot.Coquelicot.
Open Scope R.
Theorem putnam_1997_b2 
    (f g : R -> R)
    (hg : forall x : R, g x >= 0)
    (hfdiff : forall x : R, ex_derive f x /\ ex_derive_n f 2 x)
    (hfg : forall x : R, f x + Derive_n f 2 x = -x * g x * Derive f x)
    : exists M : R, (forall x : R, -M <= abs (f x) <= M).
Proof. Admitted.
