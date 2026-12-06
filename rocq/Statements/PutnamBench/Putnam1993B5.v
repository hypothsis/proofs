(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), coq/src/putnam_1993_b5.v, under the MIT License. Vendored by Thesis as Putnam1993B5: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
Require Import ZArith Reals Coquelicot.Coquelicot. From mathcomp Require Import fintype.
Theorem putnam_1993_b5
    (pdists : ('I_4 -> (R * R)) -> Prop)
    (hpdists : forall p : 'I_4 -> (R * R), pdists p = (forall i j : 'I_4, i <> j -> (exists k : Z, IZR k = norm (fst (p i) - fst (p j), (snd (p i) - snd (p j))) /\ Z.odd k = true)))
    : ~ (exists p : 'I_4 -> (R * R), pdists p).
Proof. Admitted.
