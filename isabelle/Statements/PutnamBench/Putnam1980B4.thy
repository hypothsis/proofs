(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), isabelle/putnam_1980_b4.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1980B4; only the comments are removed. *)
theory Putnam1980B4
  imports Complex_Main
begin


theorem putnam_1980_b4:
  fixes X :: "'t set"
  and A :: "nat \<Rightarrow> 't set"
  assumes Xfin: "finite X"
  and hX: "card X \<ge> 10"
  and hA: "\<forall> i \<in> {1 .. 1066}. A i \<subseteq> X \<and> card (A i) > (1 / 2) * card X"
  shows "\<exists> Y :: 't set. Y \<subseteq> X \<and> card Y = 10 \<and> (\<forall> i \<in> {1 .. 1066}. \<exists> y \<in> Y. y \<in> A i)"
  sorry

end
