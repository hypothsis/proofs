(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), isabelle/putnam_2007_b6.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam2007B6; only the comments are removed. *)
theory Putnam2007B6
  imports Complex_Main "HOL-Library.Multiset"
begin


theorem putnam_2007_b6:
  fixes f :: "nat \<Rightarrow> nat"
  defines "f \<equiv> \<lambda> n :: nat. card {M :: nat multiset. sum_mset M = fact n \<and> (\<forall> m \<in># M. \<exists> k \<in> {1::nat..n}. m = fact k)}"
  shows "\<exists> C :: real. \<forall> n :: nat. (n \<ge> 2 \<longrightarrow> ((n powr (n^2/2 - C *n)) * exp (-(n^2)/4) \<le> f n \<and> f n \<le> (n powr (n^2/2 + C * n)) * exp (-(n^2)/4)))"
  sorry

end
