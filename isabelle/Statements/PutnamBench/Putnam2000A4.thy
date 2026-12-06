(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), isabelle/putnam_2000_a4.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam2000A4; only the comments are removed. *)
theory Putnam2000A4
  imports Complex_Main "HOL-Analysis.Interval_Integral"
begin


theorem putnam_2000_a4:
  shows "\<exists> y :: real. ((\<lambda> B. interval_lebesgue_integral lebesgue 0 B (\<lambda> x. sin x * sin (x ^ 2))) \<longlongrightarrow> y) at_top"
  sorry

end
