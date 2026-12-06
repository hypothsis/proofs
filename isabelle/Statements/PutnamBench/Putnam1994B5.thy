(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), isabelle/putnam_1994_b5.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1994B5; only the comments are removed. *)
theory Putnam1994B5
  imports Complex_Main
begin


theorem putnam_1994_b5:
  fixes f :: "real \<Rightarrow> int \<Rightarrow> int"
  and n :: nat
  assumes hf: "\<forall>(\<alpha>::real)(x::int). f \<alpha> x = \<lfloor>\<alpha>*x\<rfloor>"
  and npos: "n > 0"
  shows "\<exists>\<alpha>::real. \<forall>k::nat\<in>{1..n}. (((f \<alpha>)^^k) (n^2) = n^2 - k) \<and> (f (\<alpha>^k) (n^2) = n^2 - k)"
  sorry

end
