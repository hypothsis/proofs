(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), isabelle/putnam_1972_b1.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1972B1; only the comments are removed. *)
theory Putnam1972B1
  imports Complex_Main "HOL-Analysis.Elementary_Metric_Spaces"
begin


theorem putnam_1972_b1:
  fixes S :: "real \<Rightarrow> real"
  and p :: "nat \<Rightarrow> real"
  defines "S \<equiv> (\<lambda>x::real. (\<Sum>n::nat. x^n * (x - 1)^(2*n) / (fact n)))"
  assumes hp: "\<exists>a::real>0. \<forall>x::real\<in>(ball 0 a). (\<Sum>n::nat. (p n)*x^n) = S x"
  shows "\<not>(\<exists>n::nat. p n = 0 \<and> p (n + 1) = 0 \<and> p (n + 2) = 0)"
  sorry

end
