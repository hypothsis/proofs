(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), isabelle/putnam_1994_a5.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1994A5; only the comments are removed. *)
theory Putnam1994A5
  imports Complex_Main
begin


theorem putnam_1994_a5:
  fixes r :: "nat \<Rightarrow> real"
  and S :: "real set"
  assumes rpos: "\<forall>i::nat. r i > 0"
  and rlim: "filterlim r (nhds 0) at_top"
  and hS: "S \<equiv> {x::real. (\<exists>i::nat\<Rightarrow>nat. (\<forall>j::nat\<in>{0..1993}. \<forall>k::nat\<in>{0..1993}. (j < k \<longrightarrow> i j < i k)) \<and> (x = (\<Sum>j::nat=0..1993. r (i j))))}"
  shows "\<forall>a b::real. a < b \<longrightarrow> (\<exists>c d::real. a \<le> c \<and> c < d \<and> d \<le> b \<and> {c<..<d} \<inter> S = {})"
  sorry

end
