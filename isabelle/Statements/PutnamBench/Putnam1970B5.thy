(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), isabelle/putnam_1970_b5.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1970B5; only the comments are removed. *)
theory Putnam1970B5
  imports Complex_Main
begin


theorem putnam_1970_b5:
  fixes ramp :: "int \<Rightarrow> (real \<Rightarrow> real)"
  and F :: "real \<Rightarrow> real"
  defines "ramp \<equiv> (\<lambda>n::int. (\<lambda>x::real. if x \<le> -n then -n else if (-n < x \<and> x \<le> n) then x else n))"
  shows "continuous_on UNIV F \<longleftrightarrow> (\<forall>n::nat. continuous_on UNIV ((ramp n) \<circ> F))"
  sorry

end
