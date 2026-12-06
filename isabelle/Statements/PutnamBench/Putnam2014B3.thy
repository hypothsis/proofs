(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), isabelle/putnam_2014_b3.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam2014B3; only the comments are removed. *)
theory Putnam2014B3
  imports Complex_Main "HOL-Analysis.Cartesian_Space" "HOL-Computational_Algebra.Primes"
begin


theorem putnam_2014_b3:
  fixes m n :: nat
  and A :: "rat^'n^'m"
  assumes mnpos: "m > 0 \<and> n > 0"
  and pmpncard: "CARD('m) = m \<and> CARD('n) = n"
  and Aprime: "card {p::nat. prime p \<and> (\<exists>(i::'m)(j::'n). \<bar>A$i$j\<bar> = p)} \<ge> m + n"
  shows "rank A \<ge> 2"
  sorry

end
