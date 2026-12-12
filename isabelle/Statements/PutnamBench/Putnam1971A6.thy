(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), isabelle/putnam_1971_a6.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1971A6; only the comments are removed. *)
theory Putnam1971A6
  imports Complex_Main
begin


theorem putnam_1971_a6:
  fixes c :: real
  assumes hc: "\<forall>n::nat. (n > 0 \<longrightarrow> (\<exists>m::int. n powr c = m))"
  shows "\<exists>m::int. c = m"
  sorry

end
