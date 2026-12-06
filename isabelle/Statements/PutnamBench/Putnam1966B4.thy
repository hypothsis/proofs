(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), isabelle/putnam_1966_b4.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1966B4; only the comments are removed. *)
theory Putnam1966B4
  imports Complex_Main
begin


theorem putnam_1966_b4:
  fixes m n :: nat
    and S :: "nat set"
  assumes hScard : "card S = m * n + 1"
    and hSpos : "\<forall> i \<in> S. i > 0"
  shows "\<exists> T \<subseteq> S. (card T = m + 1 \<and> (\<forall> j \<in> T. \<forall> i \<in> T. i \<noteq> j \<longrightarrow> \<not>(j dvd i)) \<or>
          (card T = n + 1 \<and> (\<forall> j \<in> T. \<forall> i \<in> T. j < i \<longrightarrow> j dvd i)))"
  sorry

end
