(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), isabelle/putnam_2010_a4.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam2010A4; only the comments are removed. *)
theory Putnam2010A4
  imports Complex_Main "HOL-Computational_Algebra.Primes"
begin


theorem putnam_2010_a4:
  fixes n :: nat
  assumes n_pos : "n > 0"
  shows "\<not> prime (10^(10^(10^n)) + 10^(10^n) + 10^n - 1)"
  sorry

end
