(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), coq/src/putnam_1997_a4.v, under the MIT License. Vendored by Thesis as Putnam1997A4: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
Require Import Basics. From mathcomp Require Import fingroup.
Open Scope group_scope.
Parameter T : finGroupType.
Theorem putnam_1997_a4
    (G : {group T})
    (f : T -> T)
    (hf : forall g1 g2 g3 h1 h2 h3 : T, ((g1 * g2 * g3) = 1 /\ (h1 * h2 * h3) = 1) -> (f g1 * f g2 * f g3 = f h1 * f h2 * f h3))
    : exists a : T, let psi := fun g => a * f g in (forall x y : T, psi (x * y) = psi x * psi y).
Proof. Admitted.
