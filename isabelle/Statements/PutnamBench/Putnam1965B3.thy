(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), isabelle/putnam_1965_b3.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1965B3; only the comments are removed. *)
theory Putnam1965B3
  imports Complex_Main
begin


theorem putnam_1965_b3:
  shows "card {(a :: int, b :: int, c :: int). a > 0 \<and> a \<le> b \<and> c > 0 \<and> a ^ 2 + b ^ 2 = c ^ 2 \<and> a * b / 2 = 2 * (a + b + c)} = 3"
  sorry

end
