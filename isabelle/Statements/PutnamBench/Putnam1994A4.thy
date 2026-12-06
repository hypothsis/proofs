(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), isabelle/putnam_1994_a4.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1994A4; only the comments are removed. *)
theory Putnam1994A4
  imports Complex_Main "HOL-Analysis.Finite_Cartesian_Product"
begin


theorem putnam_1994_a4:
  fixes A B :: "int^2^2"
  assumes ABinv: "invertible A \<and> invertible (A + B) \<and> invertible (A + 2*B) \<and> invertible (A + 3*B) \<and> invertible (A + 4*B)"
  shows "invertible (A + 5*B)"
  sorry

end
