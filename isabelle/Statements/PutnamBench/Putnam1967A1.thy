(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), isabelle/putnam_1967_a1.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1967A1; only the comments are removed. *)
theory Putnam1967A1
  imports Complex_Main
begin


theorem putnam_1967_a1:
  fixes n :: nat
  and a :: "nat \<Rightarrow> real"
  and f :: "real \<Rightarrow> real"
  defines "f \<equiv> (\<lambda>x::real. (\<Sum>i::nat=1..n. a i * sin (i*x)))"
  assumes npos: "n > 0"
  and flesin: "\<forall>x::real. \<bar>f x\<bar> \<le> \<bar>sin x\<bar>"
  shows "\<bar>\<Sum>i::nat=1..n. i * a i\<bar> \<le> 1"
  sorry

end
