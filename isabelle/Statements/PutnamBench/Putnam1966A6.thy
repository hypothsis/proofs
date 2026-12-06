(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), isabelle/putnam_1966_a6.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1966A6; only the comments are removed. *)
theory Putnam1966A6
  imports Complex_Main
begin


theorem putnam_1966_a6:
  fixes a :: "nat \<Rightarrow> nat \<Rightarrow> real"
  assumes ha: "\<forall> n \<ge> 1. a n n = n \<and> (\<forall> m \<ge> 1. m < n \<longrightarrow> a n m = m * sqrt (1 + a n (m + 1)))"
  shows "(\<lambda> n. a n 1) \<longlonglongrightarrow> 3"
  sorry

end
