(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), isabelle/putnam_1979_b6.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1979B6; only the comments are removed. *)
theory Putnam1979B6
  imports Complex_Main
begin


theorem putnam_1979_b6:
  fixes n :: "nat"
    and z :: "nat \<Rightarrow> complex"
  shows "\<bar>Re (csqrt (\<Sum> i \<in> {1::nat..n}. (z i)^2))\<bar> \<le> (\<Sum> i \<in> {1..n}. \<bar>Re (z i)\<bar>)"
  sorry

end
