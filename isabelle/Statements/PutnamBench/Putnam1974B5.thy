(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), isabelle/putnam_1974_b5.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1974B5; only the comments are removed. *)
theory Putnam1974B5
  imports Complex_Main
begin


theorem putnam_1974_b5:
  shows "\<forall>n::nat\<ge>0. (\<Sum>i::nat=0..n. (n^i)/(fact i)) > (exp n)/2"
  sorry

end
