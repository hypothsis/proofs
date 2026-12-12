(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), isabelle/putnam_2011_b6.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam2011B6; only the comments are removed. *)
theory Putnam2011B6
  imports Complex_Main "HOL-Computational_Algebra.Primes"
begin


theorem putnam_2011_b6:
  fixes p :: nat
  assumes hp: "odd p \<and> prime p"
  shows "card {n::nat\<in>{0..(p-1)}. \<not>(p dvd (\<Sum>k::nat=0..(p-1). fact k * n^k))} \<ge> (p + 1)/2"
  sorry

end
