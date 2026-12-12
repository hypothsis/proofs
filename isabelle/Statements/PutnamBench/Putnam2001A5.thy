(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), isabelle/putnam_2001_a5.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam2001A5; only the comments are removed. *)
theory Putnam2001A5
  imports Complex_Main
begin


theorem putnam_2001_a5:
  shows "\<exists>! (a :: int). \<exists>! (n :: nat). a > 0 \<and> n > 0 \<and> a^(n+1) - (a+1)^n = 2001"
  sorry

end
