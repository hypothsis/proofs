(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), isabelle/putnam_1965_a3.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1965A3; only the comments are removed. *)
theory Putnam1965A3
  imports Complex_Main
begin


theorem putnam_1965_a3:
  fixes a :: "nat \<Rightarrow> real"
  and \<alpha> :: "complex"
  shows "((\<lambda> n :: nat. (\<Sum> k = 1 .. n. exp (\<i> * a k)) / n) \<longlonglongrightarrow> \<alpha>) \<longleftrightarrow> ((\<lambda> n :: nat. (\<Sum> k = 1 .. n ^ 2. exp (\<i> * a k)) / n ^ 2) \<longlonglongrightarrow> \<alpha>)"
  sorry

end
