(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), isabelle/putnam_2008_a1.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam2008A1; only the comments are removed. *)
theory Putnam2008A1
  imports Complex_Main
begin


theorem putnam_2008_a1:
  fixes f :: "real \<Rightarrow> real \<Rightarrow> real"
  assumes hf : "\<forall> x y z :: real. f x y + f y z + f z x = 0"
  shows "\<exists> g :: real \<Rightarrow> real. \<forall> x y :: real. f x y = g x - g y"
  sorry

end
