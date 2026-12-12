(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), isabelle/putnam_1973_a3.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1973A3; only the comments are removed. *)
theory Putnam1973A3
  imports Complex_Main
begin


theorem putnam_1973_a3:
  fixes b :: "nat \<Rightarrow> real"
  defines "b \<equiv> (\<lambda>n::nat. (LEAST knk::real. (\<exists>k::int>0. knk = k + n/k)))"
  shows "\<forall>n::nat. (n > 0 \<longrightarrow> \<lfloor>b n\<rfloor> = \<lfloor>sqrt (4*n + 1)\<rfloor>)"
  sorry

end
