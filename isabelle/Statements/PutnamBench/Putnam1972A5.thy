(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), isabelle/putnam_1972_a5.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1972A5; only the comments are removed. *)
theory Putnam1972A5
  imports Complex_Main
begin


theorem putnam_1972_a5:
  fixes n :: nat
  assumes hn: "n > 1"
  shows "\<not>(n dvd (2^n - 1))"
  sorry

end
