(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), isabelle/putnam_2020_b6.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam2020B6; only the comments are removed. *)
theory Putnam2020B6
  imports Complex_Main
begin


theorem putnam_2020_b6:
  fixes n :: nat
  assumes npos: "n > 0"
  shows "(\<Sum>k::nat=1..n. (-1) ^ (nat \<lfloor>k * (sqrt 2 - 1)\<rfloor>)) \<ge> 0"
  sorry

end
