(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), isabelle/putnam_1971_b1.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1971B1; only the comments are removed. *)
theory Putnam1971B1
  imports Complex_Main
begin


theorem putnam_1971_b1:
  fixes Smul :: "'S \<Rightarrow> 'S \<Rightarrow> 'S" (infixl "\<^bold>*" 70)
  assumes hself: "\<forall>x::'S. x \<^bold>* x = x"
    and h2: "\<forall>x y z::'S. (x \<^bold>* y) \<^bold>* z = (y \<^bold>* z) \<^bold>* x"
  shows "\<forall>x y z::'S. (x \<^bold>* y) \<^bold>* z = x \<^bold>* (y \<^bold>* z) \<and> x \<^bold>* y = y \<^bold>* x"
  sorry

end
