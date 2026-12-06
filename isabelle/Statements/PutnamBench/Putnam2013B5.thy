(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), isabelle/putnam_2013_b5.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam2013B5; only the comments are removed. *)
theory Putnam2013B5
  imports Complex_Main
begin


theorem putnam_2013_b5:
  fixes n :: nat
    and k :: nat
    and fiter :: "(nat \<Rightarrow> nat) \<Rightarrow> bool"
  assumes npos: "n \<ge> 1"
    and kinX: "k \<in> {1..n}"
  defines "fiter \<equiv> \<lambda>f. (f ` {1..n} \<subseteq> {1..n} \<and> (\<forall>x::nat\<in>{1..n}. \<exists>j::nat. (f^^j) x \<le> k)) \<and> (\<forall>x::nat > n. f x = 0) \<and> f 0 = 0"
  shows "card {f::nat\<Rightarrow>nat. fiter f} = k * n^(n-1)"
  sorry

end
