(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), isabelle/putnam_1999_a5.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1999A5; only the comments are removed. *)
theory Putnam1999A5
  imports Complex_Main "HOL-Computational_Algebra.Polynomial" "HOL-Analysis.Interval_Integral"
begin


theorem putnam_1999_a5:
  shows "\<exists> C :: real. \<forall> p :: real poly. degree p = 1999 \<longrightarrow> \<bar>poly p 0\<bar> \<le> C * (interval_lebesgue_integral lebesgue (-1) 1 (\<lambda> x. \<bar>poly p x\<bar>))"
  sorry

end
