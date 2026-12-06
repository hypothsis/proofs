(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), isabelle/putnam_1978_a5.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1978A5; only the comments are removed. *)
theory Putnam1978A5
  imports Complex_Main
begin


theorem putnam_1978_a5:
  fixes n :: "nat"
    and \<mu> :: "real"
    and a :: "nat \<Rightarrow> real"
  defines "\<mu> \<equiv> (\<Sum> i \<in> {1..n}. a i)/(real n)"
  assumes npos : "n > 0"
    and ha : "\<forall> i :: nat. a i \<in> {0 :: real<..<pi}"
  shows "(\<Prod> i \<in> {1..n}. sin (a i) / (a i)) \<le> (sin \<mu> / \<mu>)^n"
  sorry

end
