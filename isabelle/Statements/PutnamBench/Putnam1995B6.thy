(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), isabelle/putnam_1995_b6.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1995B6; only the comments are removed. *)
theory Putnam1995B6
  imports Complex_Main
begin


theorem putnam_1995_b6:
  fixes S :: "real \<Rightarrow> (nat set)"
  defines "S \<equiv> (\<lambda>\<alpha>::real. {x::nat. (\<exists>n::nat. n \<ge> 1 \<and> x = \<lfloor>n*\<alpha>\<rfloor>)})"
  shows "\<not>(\<exists>\<alpha> \<beta> \<gamma>::real. \<alpha> > 0 \<and> \<beta> > 0 \<and> \<gamma> > 0 \<and> (S \<alpha>) \<inter> (S \<beta>) = {} \<and> (S \<beta>) \<inter> (S \<gamma>) = {} \<and> (S \<alpha>) \<inter> (S \<gamma>) = {} \<and> {1::nat..} = (S \<alpha>) \<union> (S \<beta>) \<union> (S \<gamma>))"
  sorry

end
