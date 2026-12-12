(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), isabelle/putnam_1968_b6.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1968B6; only the comments are removed. *)
theory Putnam1968B6
  imports Complex_Main
begin


theorem putnam_1968_b6:
  fixes compactQ :: "real set \<Rightarrow> bool"
  defines "compactQ \<equiv> \<lambda> S. compact S \<and> (\<forall> r \<in> S. \<exists> q :: rat. q = r)"
  shows "\<not>(\<exists> K :: nat \<Rightarrow> real set. (\<forall> n :: nat. compactQ (K n)) \<and> (\<forall> S :: real set. compactQ S \<longrightarrow> (\<exists> n :: nat. S \<subseteq> K n)))"
  sorry

end
