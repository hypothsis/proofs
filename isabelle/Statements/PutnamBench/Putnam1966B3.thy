(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), isabelle/putnam_1966_b3.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1966B3; only the comments are removed. *)
theory Putnam1966B3
  imports Complex_Main
begin


theorem putnam_1966_b3:
  fixes p :: "nat \<Rightarrow> real"
  assumes hpos: "\<forall> n :: nat. p n > 0"
  and hconv: "convergent (\<lambda> m. \<Sum> n = 1..m. 1 / p n)"
  shows "convergent (\<lambda> m. \<Sum> n = 1..m. (p n) * n ^ 2 / (\<Sum> i = 1..n. p i) ^ 2)"
  sorry

end
