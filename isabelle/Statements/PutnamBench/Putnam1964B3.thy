(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), isabelle/putnam_1964_b3.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1964B3; only the comments are removed. *)
theory Putnam1964B3
  imports Complex_Main
begin


theorem putnam_1964_b3:
  fixes f :: "real \<Rightarrow> real"
  assumes hf: "continuous_on UNIV f \<and> (\<forall>\<alpha>::real>0. filterlim (\<lambda>n::nat. f (n*\<alpha>)) (nhds 0) at_top)"
  shows "filterlim f (nhds 0) at_top"
  sorry

end
