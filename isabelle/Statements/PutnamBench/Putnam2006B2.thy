(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), isabelle/putnam_2006_b2.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam2006B2; only the comments are removed. *)
theory Putnam2006B2
  imports Complex_Main
begin


theorem putnam_2006_b2:
  fixes n :: nat
  and X :: "real set"
  assumes npos: "n > 0"
  and hXcard: "finite X \<and> card X = n"
  shows "\<exists> S \<subseteq> X. (S \<noteq> {}) \<and> (\<exists> m :: int. \<bar>m + (\<Sum> s \<in> S. s)\<bar> \<le> 1 / (n + 1))"
  sorry

end
