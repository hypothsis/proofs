(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), isabelle/putnam_1990_b2.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1990B2; only the comments are removed. *)
theory Putnam1990B2
  imports Complex_Main
begin


theorem putnam_1990_b2:
  fixes x z::real and P::"nat\<Rightarrow>real"
  defines "P \<equiv> \<lambda>j. (\<Prod>i=0..<j. (1 - z * x^i)) / (\<Prod>i=1..j. (z - x^i))"
  assumes xlt1 : "abs(x) < 1"
    and zgt1 : "abs(z) > 1"
  shows "1 + (\<Sum>j::nat. (1 + x^(j+1)) * P (j+1)) = 0"
  sorry

end
