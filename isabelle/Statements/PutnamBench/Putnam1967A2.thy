(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), isabelle/putnam_1967_a2.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1967A2; only the comments are removed. *)
theory Putnam1967A2
  imports Complex_Main
begin


theorem putnam_1967_a2:
  fixes S :: "nat \<Rightarrow> int"
  assumes hS0: "S 0 = 1"
  and hSn: "\<forall>n::nat\<ge>1. S n = card {A::nat\<Rightarrow>nat\<Rightarrow>nat. (\<forall>i::nat\<in>{0..(n-1)}. \<forall>j::nat\<in>{0..(n-1)}. A i j = A j i) \<and> (\<forall>j::nat\<in>{0..(n-1)}. (\<Sum>i::nat=0..(n-1). A i j) = 1) \<and> (\<forall>i j::nat. ((i \<ge> n \<or> j \<ge> n) \<longrightarrow> A i j = 0))}"
  shows "(\<forall>n::nat\<ge>1. S (n+1) = S n + n * S (n-1)) \<and> (\<forall>x::real. (\<Sum>n::nat. S n * (x^n / fact n)) = exp (x + x^2/2))"
  sorry

end
