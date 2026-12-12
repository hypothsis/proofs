(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), coq/src/putnam_1965_a4.v, under the MIT License. Vendored by Thesis as Putnam1965A4: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
From mathcomp Require Import ssrbool ssreflect ssrfun fintype.
Parameters G B : finType.
Theorem putnam_1965_a4
    (dances : G -> B -> Prop)
    (h : ~(exists b : B, forall g : G, dances g b) /\ (forall g : G, exists b : B, dances g b))
    (nonempty : inhabited G /\ inhabited B)
    : exists (g h : G) (b c : B), dances g b /\ dances h c /\ ~dances h b /\ ~dances g c.
Proof. Admitted.
