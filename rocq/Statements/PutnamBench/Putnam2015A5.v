(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), coq/src/putnam_2015_a5.v, under the MIT License. Vendored by Thesis as Putnam2015A5: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
Require Import Nat Reals Arith Znumtheory Ensembles Finite_sets.
Open Scope nat_scope.
Theorem putnam_2015_a5
    (q : nat)
    (Nq : nat)
    (qodd : odd q = true )
    (qpos : q > 0)
    (hNq : cardinal nat (fun a : nat =>  and (Rle R0 (INR a)) (Rle (INR a) (Rdiv (INR q) (INR 4))) /\ gcd a q = 1) Nq)
    : odd Nq = true <-> (exists (p k : nat), q = p^k /\ k > 0 /\ prime (Z.of_nat p) /\ (p mod 8 = 5 \/ p mod 8 = 7)).
Proof. Admitted.
