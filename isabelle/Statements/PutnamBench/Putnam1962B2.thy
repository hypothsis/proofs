(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), isabelle/putnam_1962_b2.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1962B2; only the comments are removed. *)
theory Putnam1962B2
  imports Complex_Main
begin


theorem putnam_1962_b2:
  shows "\<exists> f :: real \<Rightarrow> nat set. \<forall> a b :: real. (a < b \<longrightarrow> (f a \<subset> f b))" 
  sorry

end
