(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), isabelle/putnam_1977_b6.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1977B6; only the comments are removed. *)
theory Putnam1977B6
  imports Complex_Main "HOL-Algebra.Group"
begin


theorem putnam_1977_b6:
  fixes G (structure)
    and h :: "nat"
    and a :: "'a"
    and P H :: "'a set"
  defines "P \<equiv> {g :: 'a. \<exists> x :: 'a list. (length x \<ge> 1 \<and> (\<forall> i \<in> {1..length x}. x!i \<in> H) \<and> g = foldr (\<lambda> y z. y \<otimes>\<^bsub>G\<^esub> (z \<otimes>\<^bsub>G\<^esub> a)) x \<one>\<^bsub>G\<^esub>)}"
  assumes hG : "Group.group G"
    and ha : "a \<in> carrier G"
    and hH : "finite H \<and> subgroup H G"
    and hh : "h = card H"
    and haH : "\<forall> x \<in> H. (x \<otimes>\<^bsub>G\<^esub> a)[^]3 = \<one>\<^bsub>G\<^esub>"
  shows "finite P \<and> card P \<le> 3 * h^2"
  sorry

end
