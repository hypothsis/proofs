(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), isabelle/putnam_2013_a3.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam2013A3; only the comments are removed. *)
theory Putnam2013A3
  imports Complex_Main
begin


theorem putnam_2013_a3:
  fixes n :: nat
  and a :: "nat \<Rightarrow> real"
  and x :: real
  assumes hx: "0 < x \<and> x < 1"
  and hsum: "(\<Sum>i::nat=0..n. a i / (1 - x^(i+1))) = 0"
  shows "\<exists>y::real. 0 < y \<and> y < 1 \<and> (\<Sum>i::nat=0..n. a i * y^i) = 0"
  sorry

end
