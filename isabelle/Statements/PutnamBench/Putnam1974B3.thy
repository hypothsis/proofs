(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), isabelle/putnam_1974_b3.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1974B3; only the comments are removed. *)
theory Putnam1974B3
  imports Complex_Main
begin


theorem putnam_1974_b3:
  fixes \<alpha> :: real
  assumes ha: "cos (pi*\<alpha>) = 1/3"
  shows "\<alpha> \<notin> \<rat>"
  sorry

end
