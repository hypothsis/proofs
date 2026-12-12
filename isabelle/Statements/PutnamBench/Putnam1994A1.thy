(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), isabelle/putnam_1994_a1.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1994A1; only the comments are removed. *)
theory Putnam1994A1
  imports Complex_Main
begin


theorem putnam_1994_a1:
  fixes a :: "nat \<Rightarrow> real"
  assumes ha: "\<forall>n::nat\<ge>1. 0 < a n \<and> a n \<le> a (2*n) + a (2*n+1)"
  shows "filterlim (\<lambda>N::nat. (\<Sum>n::nat=1..N. a n)) at_top at_top"
  sorry

end
