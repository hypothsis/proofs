(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), isabelle/putnam_1969_b1.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1969B1; only the comments are removed. *)
theory Putnam1969B1
  imports Complex_Main
begin


theorem putnam_1969_b1:
  fixes n :: nat
  assumes hnpos: "n > 0"
  and hn: "24 dvd (n + 1)"
  shows "24 dvd (\<Sum> {d::nat. d dvd n})"
  sorry

end
