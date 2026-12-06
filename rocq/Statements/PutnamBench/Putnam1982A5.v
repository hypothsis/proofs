(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), coq/src/putnam_1982_a5.v, under the MIT License. Vendored by Thesis as Putnam1982A5: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
Require Import Reals.
Open Scope R.
Theorem putnam_1982_a5 
    (a b c d: nat)
    (hpos : Nat.lt 0 a /\ Nat.lt 0 b /\ Nat.lt 0 c /\ Nat.lt 0 d)
    (habcd : Nat.le (Nat.add a c) 1982 /\ INR a / INR b + INR c / INR d < 1)
    : 1 - INR a / INR b - INR c / INR d > 1/pow 1983 3.
Proof. Admitted.
