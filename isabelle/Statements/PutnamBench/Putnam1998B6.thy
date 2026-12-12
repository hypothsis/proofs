(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), isabelle/putnam_1998_b6.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1998B6; only the comments are removed. *)
theory Putnam1998B6
  imports Complex_Main
begin


theorem putnam_1998_b6:
  fixes a b c :: int
  shows "\<exists> n:: int > 0 . sqrt (n^3 + a * n^2 + b * n + c) \<notin> \<int>"
  sorry

end
