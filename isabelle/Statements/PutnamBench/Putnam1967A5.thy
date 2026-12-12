(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), isabelle/putnam_1967_a5.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1967A5; only the comments are removed. *)
theory Putnam1967A5
  imports Complex_Main "HOL-Analysis.Lebesgue_Measure"
begin


theorem putnam_1967_a5:
  fixes R :: "(real^2) set"
  assumes hR : "convex R \<and> emeasure lebesgue R > pi / 4"
  shows "\<exists> P \<in> R. \<exists> Q \<in> R. dist P Q = 1"
  sorry

end
