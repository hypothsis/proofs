(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), isabelle/putnam_2004_b1.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam2004B1; only the comments are removed. *)
theory Putnam2004B1
  imports Complex_Main "HOL-Computational_Algebra.Polynomial"
begin


theorem putnam_2004_b1:
  fixes n :: nat 
    and P :: "rat poly"
    and r :: rat
  assumes Pdeg : "degree P = n"
    and Pcoeff : "\<forall> i \<in> {0..n}. (coeff P i) \<in> \<int>"
    and Preq0 : "poly P r = 0"
  shows "\<forall>i \<in> {0..<n}. (\<Sum>j=0..i. (coeff P (n-j) * r^(i+1-j))) \<in> \<int>"
  sorry

end
