(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), isabelle/putnam_1974_b3.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1974B3; only the comments are removed. *)
theory Putnam1974B3
  imports Complex_Main
begin


theorem putnam_1974_b3:
  fixes \<alpha> :: real
  assumes ha: "cos (pi*\<alpha>) = 1/3"
  shows "\<alpha> \<notin> \<rat>"
  sorry

end
