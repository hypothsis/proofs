(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), isabelle/putnam_1972_a6.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1972A6; only the comments are removed. *)
theory Putnam1972A6
  imports Complex_Main "HOL-Analysis.Interval_Integral"
begin


theorem putnam_1972_a6:
  fixes f :: "real \<Rightarrow> real"
  and n :: nat
  assumes hfintegrable: "interval_lebesgue_integrable lebesgue 0 1 f"
  and hfint: "\<forall>i::nat\<in>{0..(n-1)}. interval_lebesgue_integral lebesgue 0 1 (\<lambda>x::real. x^i * (f x)) = 0"
  and hfintlast: "interval_lebesgue_integral lebesgue 0 1 (\<lambda>x::real. x^n * (f x)) = 1"
  shows "\<exists>S::real set. S \<subseteq> {0..1} \<and> S \<in> (sets lebesgue) \<and> emeasure lebesgue S > 0 \<and> (\<forall>x\<in>S. \<bar>f x\<bar> \<ge> 2^n*(n + 1))"
  sorry

end
