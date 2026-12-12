(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), coq/src/putnam_1982_b5.v, under the MIT License. Vendored by Thesis as Putnam1982B5: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
Require Import Reals Coquelicot.Coquelicot.
Open Scope R.
Theorem putnam_1982_b5
    (F := fix f (n: nat) (x: R) :=
        match n with 
        | O => exp 1
        | S n' => ln x / ln (f n' x)
    end)
    : forall (x: R), x > Rpower (exp 1) (exp 1) -> 
    ex_finite_lim_seq (fun n => F n x) /\ 
    let g (x: R) := Lim_seq (fun n => F n x) in
    continuity_pt g x.
Proof. Admitted.
