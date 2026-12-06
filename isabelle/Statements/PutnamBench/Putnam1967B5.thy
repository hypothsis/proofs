(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), isabelle/putnam_1967_b5.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1967B5; only the comments are removed. *)
theory Putnam1967B5
  imports Complex_Main
begin


theorem putnam_1967_b5:
  fixes n :: "nat"
  assumes hn : "n > 0"
  shows "1/(2 :: real) = (\<Sum> i \<in> {0::nat..<n}. ((n + i - 1) choose i) * ((2 :: real) powr (-(int n) - i)))"
  sorry

end
