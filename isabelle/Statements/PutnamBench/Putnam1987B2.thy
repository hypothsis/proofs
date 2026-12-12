(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), isabelle/putnam_1987_b2.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1987B2; only the comments are removed. *)
theory Putnam1987B2
  imports Complex_Main
begin


theorem putnam_1987_b2:
  fixes r s t::nat
  assumes hsum : "r + s \<le> t"
  shows "(\<Sum>i=0..s. (s choose i) / (t choose (r+i))) = (t+1) / ((t+1-s) * ((t-s) choose r))"
  sorry

end
