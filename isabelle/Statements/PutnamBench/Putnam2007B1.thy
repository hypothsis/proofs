(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), isabelle/putnam_2007_b1.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam2007B1; only the comments are removed. *)
theory Putnam2007B1
  imports Complex_Main "HOL-Computational_Algebra.Polynomial"
begin


theorem putnam_2007_b1:
  fixes f :: "int poly"
  and n :: int
  assumes hf: "\<forall>n'::nat. poly.coeff f n' \<ge> 0"
  and hfnconst: "\<exists>n'::nat. n' > 0 \<and> poly.coeff f n' > 0"
  and hn: "n > 0"
  shows "((poly f n) dvd (poly f (poly f n + 1))) \<longleftrightarrow> n = 1"
  sorry

end
