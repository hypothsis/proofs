(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), isabelle/putnam_1970_a1.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1970A1; only the comments are removed. *)
theory Putnam1970A1
  imports Complex_Main "HOL-Analysis.Elementary_Metric_Spaces"
begin


theorem putnam_1970_a1:
  fixes a b :: real
  and f :: "real \<Rightarrow> real"
  and p :: "nat \<Rightarrow> real"
  and S :: "nat set"
  defines "f \<equiv> (\<lambda>x::real. exp (a*x) * cos (b*x))"
  and "S \<equiv> {n::nat. p n = 0}"
  assumes hp : "\<exists>c::real>0. (\<forall>x::real\<in>(ball 0 c). (\<Sum>n::nat. (p n)*x^n) = f x)"
  and hab : "a > 0 \<and> b > 0"
  shows "S = {} \<or> infinite S"
  sorry

end
