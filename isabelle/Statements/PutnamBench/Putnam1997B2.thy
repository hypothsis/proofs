(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), isabelle/putnam_1997_b2.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1997B2; only the comments are removed. *)
theory Putnam1997B2
  imports Complex_Main "HOL-Analysis.Derivative"
begin


theorem putnam_1997_b2:
  fixes f g :: "real \<Rightarrow> real"
  assumes hg : "\<forall> x :: real. g x \<ge> 0"
    and hfdiff : "(f C1_differentiable_on UNIV) \<and> (deriv f) differentiable_on UNIV"
    and hfg : "\<forall> x :: real. f x + (deriv^^2) f x = -x * g x * (deriv f x)"
  shows "bounded (image (\<lambda>x::real. \<bar>f x\<bar>) UNIV)"
  sorry

end
