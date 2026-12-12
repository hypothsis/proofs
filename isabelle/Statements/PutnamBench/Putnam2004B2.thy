(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), isabelle/putnam_2004_b2.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam2004B2; only the comments are removed. *)
theory Putnam2004B2
  imports Complex_Main
begin


theorem putnam_2004_b2:
  fixes m n::nat
  assumes mnpos : "m > 0 \<and> n > 0"
  shows "fact (m+n) / (m+n)^(m+n) < (fact m / m^m) * (fact n / n^n)"
  sorry

end
