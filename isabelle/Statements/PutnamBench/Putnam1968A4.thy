(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), isabelle/putnam_1968_a4.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1968A4; only the comments are removed. *)
theory Putnam1968A4
  imports Complex_Main "HOL-Analysis.Finite_Cartesian_Product"
begin


theorem putnam_1968_a4:
  fixes n :: nat
  and S :: "nat \<Rightarrow> real^3"
  assumes hS: "\<forall> i \<in> {0..<n}. dist (S i) 0 = 1"
  shows "(\<Sum> i = 0..<n. \<Sum> j = 0..<n. if i < j then (dist (S i) (S j)) ^ 2 else 0) \<le> n ^ 2"
  sorry

end
