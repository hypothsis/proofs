(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), isabelle/putnam_1994_a3.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1994A3; only the comments are removed. *)
theory Putnam1994A3
  imports Complex_Main "HOL-Analysis.Cartesian_Space" "HOL-Analysis.Convex"
begin


theorem putnam_1994_a3:
  fixes T :: "(real^2) set"
    and Tcolors :: "(real^2) \<Rightarrow> 4"
  defines "T \<equiv> convex hull {vector [0, 0], vector [1, 0], vector [0, 1]}"
  shows "\<exists> p \<in> T. \<exists> q \<in> T. Tcolors p = Tcolors q \<and> dist p q \<ge> 2 - sqrt 2"
  sorry

end
