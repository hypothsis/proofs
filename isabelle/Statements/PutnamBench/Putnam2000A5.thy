(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), isabelle/putnam_2000_a5.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam2000A5; only the comments are removed. *)
theory Putnam2000A5
  imports Complex_Main "HOL-Analysis.Finite_Cartesian_Product" "HOL-Analysis.Elementary_Metric_Spaces"
begin


theorem putnam_2000_a5:
  fixes r :: real
  and z :: "real^2"
  and S :: "(real^2) set"
  assumes rpos: "r > 0"
  and Scard: "finite S \<and> card S = 3"
  and pint: "\<forall> p \<in> S. p$1 \<in> \<int> \<and> p$2 \<in> \<int>"
  and pcirc: "\<forall> p \<in> S. p \<in> sphere z r"
  shows "\<exists> p \<in> S. \<exists> q \<in> S. dist p q \<ge> r powr (1 / 3)"
  sorry

end
