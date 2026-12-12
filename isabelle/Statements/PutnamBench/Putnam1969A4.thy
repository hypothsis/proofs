(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), isabelle/putnam_1969_a4.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1969A4; only the comments are removed. *)
theory Putnam1969A4
  imports Complex_Main "HOL-Analysis.Interval_Integral"
begin


theorem putnam_1969_a4:
  shows "filterlim (\<lambda>n::int. (\<Sum>i::int=1..n. (-1) powi (i+1) * i powi (-i))) (nhds (interval_lebesgue_integral lebesgue 0 1 (\<lambda>x::real. x powr x))) at_top"
  sorry

end
