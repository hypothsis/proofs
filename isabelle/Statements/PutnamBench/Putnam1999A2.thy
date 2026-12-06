(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), isabelle/putnam_1999_a2.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1999A2; only the comments are removed. *)
theory Putnam1999A2
  imports Complex_Main "HOL-Computational_Algebra.Polynomial"
begin


theorem putnam_1999_a2:
  fixes p :: "real poly"
  assumes hpos : "\<forall>x. poly p x \<ge> 0"
  shows "\<exists>S :: real poly set . finite S \<and> (\<forall>x. poly p x = (\<Sum>s \<in> S. (poly s x)^2))"
  sorry

end
