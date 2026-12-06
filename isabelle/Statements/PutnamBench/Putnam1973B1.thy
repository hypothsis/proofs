(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), isabelle/putnam_1973_b1.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1973B1; only the comments are removed. *)
theory Putnam1973B1
  imports Complex_Main
begin


theorem putnam_1973_b1:
  fixes n :: nat
  and a :: "nat \<Rightarrow> int"
  assumes h_remove: "\<forall>S::nat set. ((S \<subseteq> {1..(2*n+1)} \<and> card S = 2*n) \<longrightarrow> (\<exists>T::nat set. T \<subseteq> S \<and> card T = n \<and> (\<Sum>i\<in>T. a i) = (\<Sum>i\<in>(S-T). a i)))"
  shows "\<forall>i::nat\<in>{1..(2*n+1)}. \<forall>j::nat\<in>{1..(2*n+1)}. a i = a j"
  sorry

end
