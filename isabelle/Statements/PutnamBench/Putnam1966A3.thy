(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), isabelle/putnam_1966_a3.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1966A3; only the comments are removed. *)
theory Putnam1966A3
  imports Complex_Main
begin


theorem putnam_1966_a3:
  fixes x :: "nat \<Rightarrow> real"
  assumes hx1: "0 < x 1 \<and> x 1 < 1"
  and hxi: "\<forall> n \<ge> 1. x (n + 1) = x n * (1 - x n)"
  shows "(\<lambda> n. n * x n) \<longlonglongrightarrow> 1"
  sorry

end
