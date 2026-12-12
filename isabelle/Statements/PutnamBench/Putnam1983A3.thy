(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), isabelle/putnam_1983_a3.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1983A3; only the comments are removed. *)
theory Putnam1983A3
  imports Complex_Main "HOL-Number_Theory.Cong"
begin


theorem putnam_1983_a3:
  fixes p :: "nat"
    and F :: "nat \<Rightarrow> nat"
  defines "F \<equiv> \<lambda> n::nat. (\<Sum> i=0..(p-2). ((i + 1) * n^i))"
  assumes hp : "odd p \<and> prime p"
  shows "\<forall> a b :: nat. ((a < p \<and> b < p \<and> a \<noteq> b) \<longrightarrow> \<not>([F a = F b] (mod p)))"
  sorry

end
