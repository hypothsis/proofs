(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), isabelle/putnam_2003_b3.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam2003B3; only the comments are removed. *)
theory Putnam2003B3
  imports Complex_Main
begin


theorem putnam_2003_b3:
  fixes n::nat
  assumes npos : "n > 0"
  shows "fact n = (\<Prod>i=1..n. Lcm {1..\<lfloor>n / i\<rfloor>})"
  sorry

end
