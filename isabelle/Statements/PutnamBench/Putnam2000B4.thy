(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), isabelle/putnam_2000_b4.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam2000B4; only the comments are removed. *)
theory Putnam2000B4
  imports Complex_Main
begin


theorem putnam_2000_b4:
  fixes f :: "real \<Rightarrow> real"
  assumes hf : "\<forall>x::real. f (2 * x^2 - 1) = 2 * x * f x"
    and f_cont : "continuous_on UNIV f"
  shows "\<forall>x::real. x \<ge> -1 \<and> x \<le> 1 \<longrightarrow> f x = 0"
  sorry

end
