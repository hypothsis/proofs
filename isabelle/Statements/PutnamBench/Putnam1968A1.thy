(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), isabelle/putnam_1968_a1.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1968A1; only the comments are removed. *)
theory Putnam1968A1
  imports Complex_Main "HOL-Analysis.Interval_Integral"
begin


theorem putnam_1968_a1:
  shows "22 / 7 - pi = interval_lebesgue_integral lebesgue 0 1 (\<lambda> x. x ^ 4 * (1 - x) ^ 4 / (1 + x ^ 2))"
  sorry

end
