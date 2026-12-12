(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), isabelle/putnam_2020_b5.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam2020B5; only the comments are removed. *)
theory Putnam2020B5
  imports Complex_Main
begin


theorem putnam_2020_b5:
  fixes z :: "nat \<Rightarrow> complex"
  assumes hz: "\<forall>n \<in> {1..4}. norm (z n) = 1"
    and hzne1: "\<forall>n \<in> {1..4}. z n \<noteq> 1"
  shows "3 - z 1 - z 2 - z 3 - z 4 + z 1 * z 2 * z 3 * z 4 \<noteq> 0"
  sorry

end
