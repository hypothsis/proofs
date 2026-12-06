(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), isabelle/putnam_1970_a4.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1970A4; only the comments are removed. *)
theory Putnam1970A4
  imports Complex_Main
begin


theorem putnam_1970_a4:
  fixes x :: "nat \<Rightarrow> real"
  assumes hxlim: "filterlim (\<lambda>n::nat. x n - x (n-2)) (nhds 0) at_top"
  shows "filterlim (\<lambda>n::nat. (x n - x (n-1)) / n) (nhds 0) at_top"
  sorry

end
