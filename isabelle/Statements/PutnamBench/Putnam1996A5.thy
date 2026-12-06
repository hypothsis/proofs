(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), isabelle/putnam_1996_a5.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1996A5; only the comments are removed. *)
theory Putnam1996A5
  imports Complex_Main "HOL-Computational_Algebra.Primes"
begin


theorem putnam_1996_a5:
  fixes p k :: "nat"
  defines "k \<equiv> nat \<lfloor>2 * p / 3\<rfloor>"
  assumes hpprime : "prime p"
    and hpge3 : "p > 3"
  shows "(p^2) dvd (\<Sum> i \<in> {1 :: nat..k}. p choose i)"
  sorry

end
