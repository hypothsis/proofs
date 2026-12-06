(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), isabelle/putnam_1965_a2.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1965A2; only the comments are removed. *)
theory Putnam1965A2
  imports Complex_Main
begin


theorem putnam_1965_a2:
  shows "\<forall> n > 0. (\<Sum> r = 0 .. (n - 1) div 2. ((n - 2 * r) * (n choose r) / n) ^ 2) = ((2 * n - 2) choose (n - 1)) / n"
  sorry

end
