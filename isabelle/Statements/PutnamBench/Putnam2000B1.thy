(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), isabelle/putnam_2000_b1.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam2000B1; only the comments are removed. *)
theory Putnam2000B1
  imports Complex_Main
begin


theorem putnam_2000_b1:
  fixes N :: nat
  and a b c :: "nat \<Rightarrow> int"
  assumes Nge1: "N \<ge> 1"
  and hodd: "\<forall>j::nat\<in>{0..(N-1)}. odd (a j) \<or> odd (b j) \<or> odd (c j)"
  shows "\<exists>r s t::int. card {j::nat\<in>{0..(N-1)}. odd (r * a j + s * b j + t * c j)} \<ge> 4*N/7"
  sorry

end
