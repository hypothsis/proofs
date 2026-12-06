(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), isabelle/putnam_2004_b2.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam2004B2; only the comments are removed. *)
theory Putnam2004B2
  imports Complex_Main
begin


theorem putnam_2004_b2:
  fixes m n::nat
  assumes mnpos : "m > 0 \<and> n > 0"
  shows "fact (m+n) / (m+n)^(m+n) < (fact m / m^m) * (fact n / n^n)"
  sorry

end
