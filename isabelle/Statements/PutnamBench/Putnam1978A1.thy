(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), isabelle/putnam_1978_a1.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1978A1; only the comments are removed. *)
theory Putnam1978A1
  imports Complex_Main
begin


theorem putnam_1978_a1:
  fixes S T :: "nat set"
  defines "S \<equiv> {k :: nat. \<exists> j :: nat \<le> 33. k = 3 * j + 1}"
  assumes hT : "T \<subset> S \<and> card T = 20"
  shows "\<exists> m \<in> T. \<exists> n \<in> T. m \<noteq> n \<and> m + n = 104"
  sorry

end
