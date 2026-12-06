(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), isabelle/putnam_1969_b3.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1969B3; only the comments are removed. *)
theory Putnam1969B3
  imports Complex_Main
begin


theorem putnam_1969_b3:
  fixes T :: "nat \<Rightarrow> real"
  assumes hT1: "\<forall>n::nat. (n \<ge> 1 \<longrightarrow> (T n) * (T (n+1)) = n)"
  and hT2: "filterlim (\<lambda>n::nat. (T n) / (T (n+1))) (nhds 1) at_top"
  shows "pi*(T 1)^2 = 2"
  sorry

end
