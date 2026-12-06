(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), isabelle/putnam_1979_a6.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1979A6; only the comments are removed. *)
theory Putnam1979A6
  imports Complex_Main
begin


theorem putnam_1979_a6:
  fixes n :: nat
  and p :: "nat \<Rightarrow> real"
  assumes hp: "\<forall> i \<in> {1..n}. p i \<in> {0..1}"
  shows "\<exists> x \<in> {0..1}. (\<forall> i \<in> {1..n}. x \<noteq> p i) \<and> (\<Sum> i = 1..n. 1 / \<bar>x - p i\<bar>) \<le> 8 * n * (\<Sum> i = 1..n. 1 / (2 * i - 1))"
  sorry

end
