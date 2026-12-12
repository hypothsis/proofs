(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), isabelle/putnam_2009_b1.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam2009B1; only the comments are removed. *)
theory Putnam2009B1
  imports Complex_Main "HOL-Computational_Algebra.Primes"
begin


theorem putnam_2009_b1:
  fixes isquotprodprimefact :: "rat \<Rightarrow> bool"
  defines "isquotprodprimefact \<equiv> (\<lambda>q::rat. (\<exists>(k::nat)(m::nat)(a::nat\<Rightarrow>nat)(b::nat\<Rightarrow>nat).
    (\<forall>i::nat\<in>{0..(k-1)}. prime (a i)) \<and> (\<forall>j::nat\<in>{0..(m-1)}. prime (b j))
    \<and> q = (\<Prod>i::nat=0..(k-1). fact (a i)) / (\<Prod>j::nat=0..(m-1). fact (b j))))"
  shows "\<forall>q::rat. (q > 0 \<longrightarrow> isquotprodprimefact q)"
  sorry

end
