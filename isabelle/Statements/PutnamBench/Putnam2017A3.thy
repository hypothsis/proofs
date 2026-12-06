(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), isabelle/putnam_2017_a3.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam2017A3; only the comments are removed. *)
theory Putnam2017A3
  imports Complex_Main "HOL-Analysis.Set_Integral" "HOL-Analysis.Lebesgue_Measure"
begin


theorem putnam_2017_a3:
  fixes a b :: real
  and f g :: "real \<Rightarrow> real"
  and I :: "nat \<Rightarrow> real"
  assumes altb: "a < b"
  and fgcont: "continuous_on {a..b} f \<and> continuous_on {a..b} g"
  and fgimg: "f ` {a..b} \<subseteq> {0<..} \<and> g ` {a..b} \<subseteq> {0<..}"
  and fgint: "set_lebesgue_integral lebesgue {a<..<b} f = set_lebesgue_integral lebesgue {a<..<b} g"
  and fneg: "\<exists>x::real\<in>{a..b}. f x \<noteq> g x"
  and hI: "\<forall>n::nat>0. I n = set_lebesgue_integral lebesgue {a<..<b} (\<lambda>x::real. (f x)^(n+1) / (g x)^n)"
  shows "(\<forall>n::nat>0. I (n+1) > I n) \<and> filterlim I at_top at_top"
  sorry

end
