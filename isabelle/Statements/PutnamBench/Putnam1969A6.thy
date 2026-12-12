(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), isabelle/putnam_1969_a6.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1969A6; only the comments are removed. *)
theory Putnam1969A6
  imports Complex_Main
begin


theorem putnam_1969_a6:
  fixes x :: "nat \<Rightarrow> real"
  and y :: "nat \<Rightarrow> real"
  assumes hy1: "\<forall>n::nat\<ge>2. y n = x (n-1) + 2*(x n)"
  and hy2: "\<exists>c::real. filterlim y (nhds c) at_top"
  shows "\<exists>C::real. filterlim x (nhds C) at_top"
  sorry

end
