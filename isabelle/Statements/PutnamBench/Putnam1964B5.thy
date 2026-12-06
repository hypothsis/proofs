(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), isabelle/putnam_1964_b5.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1964B5; only the comments are removed. *)
theory Putnam1964B5
  imports Complex_Main
begin


theorem putnam_1964_b5:
  fixes a :: "nat \<Rightarrow> nat"
  and b :: "nat \<Rightarrow> nat"
  assumes ha: "strict_mono a \<and> (\<forall>n::nat. a n > 0)"
  and hb: "b 0 = a 0 \<and> (\<forall>n::nat. b (n+1) = lcm (b n) (a (n+1)))"
  shows "summable (\<lambda>n::nat. 1 / b n)"
  sorry

end
