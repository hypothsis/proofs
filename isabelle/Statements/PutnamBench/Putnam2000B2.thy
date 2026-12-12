(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), isabelle/putnam_2000_b2.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam2000B2; only the comments are removed. *)
theory Putnam2000B2
  imports Complex_Main
begin


theorem putnam_2000_b2:
  shows "\<forall>m n::nat. (m \<ge> 1 \<longrightarrow> n \<ge> m \<longrightarrow> n dvd ((gcd m n) * (n choose m)))"
  sorry

end
