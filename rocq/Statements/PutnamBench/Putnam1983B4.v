(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), coq/src/putnam_1983_b4.v, under the MIT License. Vendored by Thesis as Putnam1983B4: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
Require Import ZArith Reals Coquelicot.Coquelicot.
Open Scope Z_scope.
Theorem putnam_1983_b4
    (m : Z)
    (hm : m > 0)
    (f : Z -> Z := fun n => n + floor (sqrt (IZR n)))
    (A := fix a (n: nat) :=
        match n with
        | O => m
        | S n' => f (a n')
    end)
    : exists (i : nat) (s : Z), A i = s^2.
Proof. Admitted.
