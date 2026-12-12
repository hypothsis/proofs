(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), isabelle/putnam_1962_a1.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1962A1; only the comments are removed. *)
theory Putnam1962A1
  imports Complex_Main "HOL-Analysis.Finite_Cartesian_Product" "HOL-Analysis.Convex"
begin


theorem putnam_1962_a1:
  fixes S :: "(real^2) set"
  assumes hS : "card S = 5"
    and hnoncol : "\<forall> s \<subseteq> S. card s = 3 \<longrightarrow> \<not>collinear s"
  shows "\<exists> T \<subseteq> S. card T = 4 \<and> \<not>(\<exists> t \<in> T. t \<in> convex hull (T - {t}))"
  sorry

end
