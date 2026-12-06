(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), isabelle/putnam_1998_a3.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1998A3; only the comments are removed. *)
theory Putnam1998A3
  imports Complex_Main "HOL-Analysis.Derivative"
begin


theorem putnam_1998_a3:
  fixes f :: "real \<Rightarrow> real"
  assumes hf : "\<forall>n::nat\<in>{0..2}. ((deriv^^n) f) C1_differentiable_on UNIV"
  shows "\<exists> a :: real. f a * deriv f a * (deriv^^2) f a * (deriv^^3) f a \<ge> 0"
  sorry

end
