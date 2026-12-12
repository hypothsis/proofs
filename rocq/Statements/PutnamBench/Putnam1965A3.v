(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), coq/src/putnam_1965_a3.v, under the MIT License. Vendored by Thesis as Putnam1965A3: the comments are removed, and top-level Variable and Hypothesis declarations are written as Parameter and Axiom, the same assumptions, visible to a proof file. *)
Require Import Reals Coquelicot.Complex Coquelicot.Hierarchy.
Theorem putnam_1965_a3
    (a : nat -> R)
    (alpha : C)
    (euler : R -> C := (fun x : R => Cplus (cos x) (Cmult Ci (sin x))))
    : (filterlim (fun n : nat => Cdiv (sum_n (fun k : nat => euler (a k)) (n - 1)) (INR n)) eventually (locally alpha)) <-> 
      (filterlim (fun n : nat => Cdiv (sum_n (fun k : nat => euler (a k)) (n ^ 2 - 1)) (INR (n ^ 2))) eventually (locally alpha)).
Proof. Admitted.
