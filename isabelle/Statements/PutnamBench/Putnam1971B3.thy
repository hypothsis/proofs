(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), isabelle/putnam_1971_b3.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1971B3; only the comments are removed. *)
theory Putnam1971B3
  imports Complex_Main "HOL-Analysis.Lebesgue_Measure"
begin


theorem putnam_1971_b3:
  fixes T :: "real"
  assumes hT : "T > 0"
  shows "emeasure lebesgue {t :: real. t \<ge> T \<and> \<lfloor>t\<rfloor> = 2 * \<lfloor>t - T\<rfloor>} = 1"
  sorry

end
