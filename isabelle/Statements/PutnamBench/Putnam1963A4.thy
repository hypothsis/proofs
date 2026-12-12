(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), isabelle/putnam_1963_a4.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1963A4; only the comments are removed. *)
theory Putnam1963A4
  imports Complex_Main "HOL-Library.Liminf_Limsup" "HOL-Library.Extended_Real"
begin


theorem putnam_1963_a4:
  fixes apos::"(nat\<Rightarrow>real) \<Rightarrow> bool" and f::"(nat\<Rightarrow>real) \<Rightarrow> nat \<Rightarrow> ereal"
  defines "apos \<equiv> \<lambda>a. \<forall>n. a n > 0"
    and "f \<equiv> \<lambda>a::(nat\<Rightarrow>real). \<lambda>n::nat. ereal (n * (((1 + a (n+1)) / (a n)) - 1))"
  shows "(\<forall>a::(nat\<Rightarrow>real). apos a \<longrightarrow> (limsup (f a)) \<ge> 1) \<and> \<not>(\<exists> c > 1. \<forall>a. apos a \<longrightarrow> (limsup (f a)) \<ge> c)"
  sorry

end
