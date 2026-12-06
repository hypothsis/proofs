(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), isabelle/putnam_2004_a3.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam2004A3; only the comments are removed. *)
theory Putnam2004A3
  imports Complex_Main "HOL-Analysis.Determinants"
begin


theorem putnam_2004_a3:
  fixes u::"nat\<Rightarrow>real"
  assumes hubase : "u 0 = 1 \<and> u 1 = 1 \<and> u 2 = 1"
    and hudet : "\<forall>n::nat. det (vector[vector[u n, u (n+1)], vector[u (n+2), u (n+3)]]) = fact n"
  shows "\<forall>n::nat. u n \<in> \<int>"
  sorry

end
