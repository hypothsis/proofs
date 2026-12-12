(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), isabelle/putnam_1995_a4.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1995A4; only the comments are removed. *)
theory Putnam1995A4
  imports Complex_Main
begin


theorem putnam_1995_a4:
  fixes n :: nat
  and necklace :: "nat \<Rightarrow> int"
  assumes hn: "n > 0"
  and hnecklacesum: "(\<Sum>i::nat=0..(n-1). necklace i) = n - 1"
  shows "\<exists>cut::nat\<in>{0..(n-1)}. \<forall>k::nat\<in>{0..(n-1)}. (\<Sum>i::nat\<le>k. necklace ((cut + i) mod n)) \<le> k"
  sorry

end
