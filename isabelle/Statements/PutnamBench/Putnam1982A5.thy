(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), isabelle/putnam_1982_a5.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1982A5; only the comments are removed. *)
theory Putnam1982A5
  imports Complex_Main
begin


theorem putnam_1982_a5:
  fixes a b c d :: "nat"
  assumes hpos : "a > 0 \<and> b > 0 \<and> c > 0 \<and> d > 0"
    and hac : "a + c \<le> 1982"
    and hfrac : "(real a) / b + (real c) / d < 1"
  shows "(1 - (real a)/b - (real c)/d) > 1 / 1983^3"
  sorry

end
