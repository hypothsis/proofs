(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), isabelle/putnam_1962_b5.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1962B5; only the comments are removed. *)
theory Putnam1962B5
  imports Complex_Main
begin


theorem putnam_1962_b5:
  fixes n :: "int"
  assumes ng1 : "n > 1"
  shows "(3 * (real_of_int n) + 1) / (2 * n + 2) < (\<Sum> i \<in> {1..n}. (((real_of_int i) / n) powr (real_of_int n))) \<and> 
  (\<Sum> i \<in> {1..n}. (((real_of_int i) / n) powr (real_of_int n))) < 2"
  sorry

end
