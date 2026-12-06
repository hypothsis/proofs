(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), coq/src/putnam_2014_a1.v, under the MIT License. Vendored by Thesis as Putnam2014A1: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
Require Import Reals Factorial Znumtheory Coquelicot.Derive.
Theorem putnam_2014_a1
    (f : R -> R := fun x => (1 - x + x^2) * (exp x))
    (hf : forall x : R, forall n : nat, ex_derive_n f n x)
    (coeff : nat -> R := fun i => Derive_n f i 0 / INR (fact i))
    (n : nat)
    (hcoeff : coeff n <> 0)
    : exists a b: Z, b <> 0%Z /\ coeff n = IZR a / IZR b /\ Zis_gcd a b 1 /\ (a = 1%Z \/ prime a).
Proof. Admitted.
