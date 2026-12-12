(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), isabelle/putnam_1971_b6.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1971B6; only the comments are removed. *)
theory Putnam1971B6
  imports Complex_Main
begin


theorem putnam_1971_b6:
  fixes \<delta> :: "nat \<Rightarrow> nat"
  defines "\<delta> \<equiv> (\<lambda>n::nat. (GREATEST t::nat. odd t \<and> t dvd n))"
  shows "\<forall>x::nat. (x > 0 \<longrightarrow> \<bar>(\<Sum>i::nat=1..x. (\<delta> i)/(i :: real)) - 2*x/3\<bar> < 1)"
  sorry

end
