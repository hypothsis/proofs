(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), isabelle/putnam_2012_a1.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam2012A1; only the comments are removed. *)
theory Putnam2012A1
  imports Complex_Main
begin


theorem putnam_2012_a1:
  fixes d :: "nat \<Rightarrow> real"
  assumes hd: "\<forall> i < 12. d i \<in> {1 <..< 12}"
  shows "\<exists> i j k :: nat. i < 12 \<and> j < 12 \<and> k < 12 \<and> i \<noteq> j \<and> i \<noteq> k \<and> j \<noteq> k \<and> d k \<ge> d i \<and> d k \<ge> d j \<and> (d i) ^ 2 + (d j) ^ 2 > (d k) ^ 2"
  sorry

end
