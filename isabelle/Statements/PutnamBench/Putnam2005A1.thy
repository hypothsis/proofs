(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), isabelle/putnam_2005_a1.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam2005A1; only the comments are removed. *)
theory Putnam2005A1
  imports Complex_Main
begin


theorem putnam_2005_a1:
  shows "\<forall> n :: int. n > 0 \<longrightarrow> (\<exists> k :: nat. \<exists> a :: nat \<Rightarrow> (nat \<times> nat).
        n = (\<Sum> i\<in>{1..k}. 2^(fst (a i)) * 3^(snd (a i))) \<and>
        (\<forall> i \<in> {1..k}. \<forall> j \<in> {1..k}. i \<noteq> j \<longrightarrow> (\<not> (2^(fst (a i)) * 3^(snd (a i)) dvd 2^(fst (a j)) * 3^(snd (a j))))))"
  sorry

end
