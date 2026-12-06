(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), isabelle/putnam_1992_b2.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1992B2; only the comments are removed. *)
theory Putnam1992B2
  imports Complex_Main "HOL-Computational_Algebra.Polynomial"
begin


theorem putnam_1992_b2:
  fixes Q :: "nat \<Rightarrow> nat \<Rightarrow> nat"
  defines "Q \<equiv> (\<lambda>n k::nat. coeff ((monom 1 0 + monom 1 1 + monom 1 2 + monom 1 3)^n) k)"
  shows "\<forall>n k::nat. Q n k = (\<Sum>j::nat=0..k. (n choose j) * (if 2 * j \<le> k then n choose (k - 2*j) else 0))"
  sorry

end
