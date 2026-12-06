(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), isabelle/putnam_1992_a1.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1992A1; only the comments are removed. *)
theory Putnam1992A1
  imports Complex_Main
begin


theorem putnam_1992_a1:
  fixes f :: "int \<Rightarrow> int"
  shows "(f = (\<lambda>n::int. 1 - n)) \<longleftrightarrow> ((\<forall>n::int. f (f n) = n) \<and> (\<forall>n::int. f (f (n+2) + 2) = n) \<and> f 0 = 1)"
  sorry

end
