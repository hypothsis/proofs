(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), isabelle/putnam_1965_a2.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1965A2; only the comments are removed. *)
theory Putnam1965A2
  imports Complex_Main
begin


theorem putnam_1965_a2:
  shows "\<forall> n > 0. (\<Sum> r = 0 .. (n - 1) div 2. ((n - 2 * r) * (n choose r) / n) ^ 2) = ((2 * n - 2) choose (n - 1)) / n"
  sorry

end
