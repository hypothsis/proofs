(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), isabelle/putnam_1988_b6.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1988B6; only the comments are removed. *)
theory Putnam1988B6
  imports Complex_Main
begin


theorem putnam_1988_b6:
  fixes trinums :: "int set"
  defines "trinums \<equiv> {t :: int. \<exists> n :: nat. t = (n * (n + 1)) / 2}"
  shows "infinite {(a :: int, b :: int). \<forall> t > 0. (a * t + b) \<in> trinums \<longleftrightarrow> t \<in> trinums}"
  sorry

end
