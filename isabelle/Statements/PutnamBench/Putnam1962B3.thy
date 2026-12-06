(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), isabelle/putnam_1962_b3.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1962B3; only the comments are removed. *)
theory Putnam1962B3
  imports Complex_Main "HOL-Analysis.Finite_Cartesian_Product" "HOL-Analysis.Convex" "HOL-Analysis.Elementary_Topology" "HOL-Analysis.Elementary_Metric_Spaces"
begin


theorem putnam_1962_b3:
  fixes S :: "(real^2) set"
  assumes hS : "convex S \<and> 0 \<in> S"
    and htopo : "0 \<in> interior S \<or> closed S"
    and hray : "\<forall> P :: real^2. P \<noteq> 0 \<longrightarrow> (\<exists> (Q :: real^2) (k :: real). k > 0 \<and> Q$1 = k * P$1 \<and> Q$2 = k * Q$2 \<and> Q \<notin> S)"
  shows "bounded S"
  sorry

end
