(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), coq/src/putnam_2015_b1.v, under the MIT License. Vendored by Thesis as Putnam2015B1: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
Require Import Reals List Coquelicot.Derive.
Open Scope R_scope.
Theorem putnam_2015_b1
    (f : R -> R)
    (fdiff : forall x : R, ex_derive_n f 3 x)
    (hf : Prop := exists l : list R, length l = 5%nat /\ NoDup l /\ (forall x, In x l -> f x = 0))
    (g : R -> R := fun x => f x + 6 * (Derive_n f 1) x + 12 * (Derive_n f 2) x + 8 * (Derive_n f 3) x)
    : exists (l': list R), length l' = 2%nat /\ NoDup l' /\ forall x, In x l' -> g x = 0.
Proof. Admitted.
