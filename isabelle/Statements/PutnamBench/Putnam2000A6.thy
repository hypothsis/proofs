(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), isabelle/putnam_2000_a6.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam2000A6; only the comments are removed. *)
theory Putnam2000A6
  imports Complex_Main "HOL-Computational_Algebra.Polynomial"
begin


theorem putnam_2000_a6:
  fixes f :: "int poly"
  and a :: "nat \<Rightarrow> int"
  assumes ha0: "a 0 = 0"
  and ha: "\<forall>n::nat. a (n + 1) = poly f (a n)"
  shows "(\<exists>m::nat>0. a m = 0) \<longrightarrow> (a 1 = 0 \<or> a 2 = 0)"
  sorry

end
