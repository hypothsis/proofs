(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), isabelle/putnam_2008_b4.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam2008B4; only the comments are removed. *)
theory Putnam2008B4
  imports Complex_Main "HOL-Computational_Algebra.Primes" "HOL-Computational_Algebra.Polynomial" "HOL-Number_Theory.Cong"
begin


theorem putnam_2008_b4:
  fixes p :: nat
  and h :: "int poly"
  assumes hp: "prime p"
  and hh: "\<forall> i \<in> {0 .. p ^ 2 - 1}. \<forall> j \<in> {0 .. p ^ 2 - 1}. [poly h i = poly h j] (mod p ^ 2) \<longrightarrow> i = j"
  shows "\<forall> i \<in> {0 .. p ^ 3 - 1}. \<forall> j \<in> {0 .. p ^ 3 - 1}. [poly h i = poly h j] (mod p ^ 3) \<longrightarrow> i = j"
  sorry

end
