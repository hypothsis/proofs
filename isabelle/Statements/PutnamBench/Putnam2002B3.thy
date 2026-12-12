(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), isabelle/putnam_2002_b3.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam2002B3; only the comments are removed. *)
theory Putnam2002B3
  imports Complex_Main
begin


theorem putnam_2002_b3:
  fixes e :: real
  and f :: "int \<Rightarrow> real"
  defines "e \<equiv> exp 1"
  and "f \<equiv> \<lambda> n :: int. 1 / e - (1 - 1 / n) powi n" 
  shows "\<forall> n :: int. n > 1 \<longrightarrow> 1 / (2 * n * e) < f n \<and> f n < 1 / (n * e)"
  sorry

end
