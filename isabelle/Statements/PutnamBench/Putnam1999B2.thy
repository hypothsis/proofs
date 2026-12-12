(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), isabelle/putnam_1999_b2.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1999B2; only the comments are removed. *)
theory Putnam1999B2
  imports Complex_Main "HOL-Computational_Algebra.Polynomial"
begin


theorem putnam_1999_b2:
  fixes P Q :: "complex poly"
  assumes hQ: "degree Q = 2"
  assumes hP: "\<forall> x :: complex. poly P x = poly Q x * poly ((pderiv^^2) P) x"
  shows "(\<exists> x1 x2 :: complex. x1 \<noteq> x2 \<and> poly P x1 = 0 \<and> poly P x2 = 0) \<longrightarrow> (\<exists> S :: complex set. card S = degree P \<and> (\<forall> z \<in> S. poly P z = 0))" 
  sorry

end
