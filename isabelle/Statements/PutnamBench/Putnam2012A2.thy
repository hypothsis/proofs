(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), isabelle/putnam_2012_a2.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam2012A2; only the comments are removed. *)
theory Putnam2012A2
  imports Complex_Main
begin


theorem putnam_2012_a2:
  fixes Smul :: "'S \<Rightarrow> 'S \<Rightarrow> 'S" (infixl "\<^bold>*" 70)
  and a b c :: 'S
  assumes Smulasg: "abel_semigroup Smul"
  and hS: "\<forall>x y::'S. \<exists>z::'S. x \<^bold>* z = y"
  and habc: "a \<^bold>* c = b \<^bold>* c"
  shows "a = b"
  sorry

end
