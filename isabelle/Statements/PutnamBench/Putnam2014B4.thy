(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), isabelle/putnam_2014_b4.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam2014B4; only the comments are removed. *)
theory Putnam2014B4
  imports Complex_Main "HOL-Computational_Algebra.Polynomial"
begin


theorem putnam_2014_b4:
  fixes n :: nat
  and P :: "complex poly"
  assumes npos: "n > 0"
  and Px: "degree P = n \<and> (\<forall>k::nat\<in>{0..n}. coeff P k = 2 ^ (k*(n-k)))"
  shows "\<forall>r::complex. (poly P r = 0 \<longrightarrow> Im r = 0)"
  sorry

end
