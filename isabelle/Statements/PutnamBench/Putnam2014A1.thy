(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), isabelle/putnam_2014_a1.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam2014A1; only the comments are removed. *)
theory Putnam2014A1
  imports Complex_Main "HOL-Analysis.Derivative" "HOL-Computational_Algebra.Primes"
begin


theorem putnam_2014_a1:
  fixes f::"real\<Rightarrow>real" and coeff::"nat\<Rightarrow>real" and n::nat
  defines "f \<equiv> \<lambda>x. (1 - x + x^2) * exp (x)"
    and "coeff \<equiv> \<lambda>n. (deriv^^n) f 0 / fact n"
  assumes non_zero : "coeff n \<noteq> 0"
  shows "\<exists>r::rat. coeff n = r \<and> (fst (quotient_of r) = 1 \<or> prime (fst (quotient_of r)))"
  sorry

end
