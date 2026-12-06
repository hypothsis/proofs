(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), coq/src/putnam_2014_b4.v, under the MIT License. Vendored by Thesis as Putnam2014B4: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
Require Import Reals Coquelicot.Coquelicot.
Open Scope C.
Theorem putnam_2014_b4
    (n : nat)
    (npos : ge n 0)
    (P : C -> C := fun r => sum_n (fun k => (2 * ((INR k) * (INR n - INR k)) * r ^ k)) n)
    : forall r : C, P r = 0 -> (exists (t : R), r = RtoC t). 
Proof. Admitted.
