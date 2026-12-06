(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), isabelle/putnam_1964_b1.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1964B1; only the comments are removed. *)
theory Putnam1964B1
  imports Complex_Main "HOL-Library.Extended_Nonnegative_Real"
begin


theorem putnam_1964_b1:
  fixes a :: "nat \<Rightarrow> int"
  and b :: "nat \<Rightarrow> ennreal"
  assumes apos: "\<forall>k::nat. a k > 0"
  and ha: "summable (\<lambda>n::nat. 1 / a n)"
  defines "b \<equiv> (\<lambda>n::nat. if finite {k::nat. a k \<le> n} then card {k::nat. a k \<le> n} else \<infinity>)"
  shows "filterlim (\<lambda>n::nat. b n / n) (nhds 0) at_top"
  sorry

end
