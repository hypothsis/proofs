(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), isabelle/putnam_1967_b5.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1967B5; only the comments are removed. *)
theory Putnam1967B5
  imports Complex_Main
begin


theorem putnam_1967_b5:
  fixes n :: "nat"
  assumes hn : "n > 0"
  shows "1/(2 :: real) = (\<Sum> i \<in> {0::nat..<n}. ((n + i - 1) choose i) * ((2 :: real) powr (-(int n) - i)))"
  sorry

end
