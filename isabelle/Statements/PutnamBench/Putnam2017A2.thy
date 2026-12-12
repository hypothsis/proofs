(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), isabelle/putnam_2017_a2.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam2017A2; only the comments are removed. *)
theory Putnam2017A2
  imports Complex_Main "HOL-Computational_Algebra.Polynomial"
begin


theorem putnam_2017_a2:
  fixes Q :: "nat \<Rightarrow> real poly"
  assumes hQbase: "\<forall>x::real. Q 0 = monom 1 0 \<and> Q 1 = monom 1 1"
  and hQn: "\<forall>n::nat. Q (n + 2) * Q n = (Q (n-1))^2 - 1"
  shows "\<forall>n::nat>0. \<exists>P::int poly. Q n = map_poly real_of_int P"
  sorry

end
