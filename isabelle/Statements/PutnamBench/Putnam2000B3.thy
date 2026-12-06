(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), isabelle/putnam_2000_b3.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam2000B3; only the comments are removed. *)
theory Putnam2000B3
  imports Complex_Main "HOL-Analysis.Derivative"
begin


theorem putnam_2000_b3:
  fixes N :: nat
  and a :: "nat \<Rightarrow> real"
  and f :: "real \<Rightarrow> real"
  and mult :: "(real \<Rightarrow> real) \<Rightarrow> real \<Rightarrow> nat"
  and M :: "nat \<Rightarrow> nat"
  assumes Npos: "N > 0"
  and haN: "a N \<noteq> 0"
  defines "f \<equiv> (\<lambda>t::real. (\<Sum>j::nat=1..N. a j * sin (2*pi*j*t)))"
  assumes hmult: "\<forall>(g::real\<Rightarrow>real)(t::real). ((\<exists>c::nat. (deriv^^c) g t \<noteq> 0) \<longrightarrow> mult g t = (LEAST k::nat. (deriv^^k) g t \<noteq> 0))"
  defines "M \<equiv> (\<lambda>k::nat. (\<Sum>\<^sub>\<infinity>t::real\<in>{0..<1}. mult ((deriv^^k) f) t))"
  shows "(\<forall>i j::nat. (i \<le> j \<longrightarrow> M i \<le> M j)) \<and> filterlim M (nhds (2*N)) at_top"
  sorry

end
