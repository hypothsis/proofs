(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), coq/src/putnam_2003_b4.v, under the MIT License. Vendored by Thesis as Putnam2003B4: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
Require Import Reals ZArith Coquelicot.Coquelicot.
Theorem putnam_2003_b4
    (a b c d e: Z)
    (r1 r2 r3 r4: R)
    (ha : ~ Z.eq a 0)
    : let a := IZR a in 
    let b := IZR b in 
    let c := IZR c in 
    let d := IZR d in 
    let e := IZR e in 
    (forall (z: R), a * z ^ 4 + b * z ^ 3 + c * z ^ 2 + d * z + e = a * (z - r1) * (z - r2) * (z - r3) * (z - r4)) ->
    ((exists (p q: Z), r1 + r2 = IZR p / IZR q) /\ r1 + r2 <> r3 + r4) -> (exists (p q: Z), r1 * r2 = IZR p / IZR q).
Proof. Admitted.
