(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), isabelle/putnam_1981_b3.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1981B3; only the comments are removed. *)
theory Putnam1981B3
  imports Complex_Main "HOL-Computational_Algebra.Primes"
begin


theorem putnam_1981_b3:
  fixes P::"nat\<Rightarrow>bool"
  defines "P \<equiv> \<lambda>n. \<forall>p::nat. (prime p \<and> p dvd (n^2 + 3)) \<longrightarrow> (\<exists>k::nat. k^2 < n \<and> p dvd (k^2 + 3))"
  shows "\<forall>n::nat. \<exists>m::nat. m > n \<and> P m"
  sorry

end
