(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), isabelle/putnam_1969_a2.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1969A2; only the comments are removed. *)
theory Putnam1969A2
  imports Complex_Main "HOL-Combinatorics.Permutations"
begin


theorem putnam_1969_a2:
  fixes D :: "nat \<Rightarrow> nat \<Rightarrow> real"
  and ndet :: "(nat \<Rightarrow> nat \<Rightarrow> real) \<Rightarrow> nat \<Rightarrow> real"
  defines "D \<equiv> (\<lambda>i j::nat. \<bar>i - j\<bar>)"
  and "ndet \<equiv> (\<lambda>(A::nat\<Rightarrow>nat\<Rightarrow>real)(n::nat). (\<Sum>p\<in>{p'::nat\<Rightarrow>nat. p' permutes {0..(n-1)} \<and> (\<forall>i::nat\<ge>n. p' i = i)}. (sign p * (\<Prod>i::nat=0..(n-1). A i (p i)))))"
  shows "\<forall>n::nat. (n > 0 \<longrightarrow> ndet D n = (-1)^(n-1) * (n-1) * 2^(n-2))"
  sorry

end
