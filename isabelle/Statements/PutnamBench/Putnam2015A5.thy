(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), isabelle/putnam_2015_a5.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam2015A5; only the comments are removed. *)
theory Putnam2015A5
  imports Complex_Main "HOL-Computational_Algebra.Primes"
begin


theorem putnam_2015_a5:
  fixes q :: nat
  and Nq :: nat
  assumes qodd: "odd q"
  and qpos: "q > 0"
  and hNq: "Nq = card {a::nat. 0 < a \<and> a < (real q)/4 \<and> gcd a q = 1}"
  shows "odd Nq \<longleftrightarrow> (\<exists>p k::nat. q = p^k \<and> k > 0 \<and> prime p \<and> (p mod 8 = 5 \<or> p mod 8 = 7))"
  sorry

end
