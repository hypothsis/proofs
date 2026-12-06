(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), isabelle/putnam_1980_a5.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1980A5; only the comments are removed. *)
theory Putnam1980A5
  imports Complex_Main "HOL-Computational_Algebra.Polynomial" "HOL-Analysis.Interval_Integral"
begin


theorem putnam_1980_a5:
  fixes P :: "real poly"
  and xeqs :: "real \<Rightarrow> bool"
  defines "xeqs \<equiv> \<lambda> x :: real. 0 = interval_lebesgue_integral lebesgue 0 x (\<lambda> t. poly P t * sin t) \<and> 0 = interval_lebesgue_integral lebesgue 0 x (\<lambda> t. poly P t * cos t)"
  assumes Pnonconst: "degree P > 0"
  shows "finite {x :: real. xeqs x}"
  sorry

end
