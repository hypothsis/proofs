(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), coq/src/putnam_2009_b1.v, under the MIT License. Vendored by Thesis as Putnam2009B1: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
From mathcomp Require Import ssrbool seq ssrnat prime rat ssralg ssrnum ssrint.

Local Open Scope ring_scope.

Theorem putnam_2009_b1 :
  let fact_prod (ls : seq nat) : rat := \prod_(i <- ls) (i`!)%:Q in
  forall q : rat, q > 0 -> exists n d : seq nat,
  all prime (n ++ d) /\ fact_prod n / fact_prod d = q.
Proof. Admitted.
