(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), isabelle/putnam_1966_a4.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1966A4; only the comments are removed. *)
theory Putnam1966A4
  imports Complex_Main
begin


theorem putnam_1966_a4:
  fixes a :: "nat \<Rightarrow> int"
  assumes ha1: "a 1 = 2"
  and hai: "\<forall> n \<ge> 1. a (n + 1) = (if (\<exists> m :: int. m ^ 2 = a n + 1) then a n + 2 else a n + 1)"
  shows "\<forall> n \<ge> 1. a n = n + round (sqrt n)"
  sorry

end
