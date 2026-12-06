(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), isabelle/putnam_1993_a4.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1993A4; only the comments are removed. *)
theory Putnam1993A4
  imports Complex_Main
begin


theorem putnam_1993_a4:
  fixes x y::"nat\<Rightarrow>nat"
  assumes hx : "\<forall>i \<in> {0..<19}. x i > 0 \<and> x i \<le> 93"
    and hy : "\<forall>j \<in> {0..<93}. y j > 0 \<and> y j \<le> 19"
  shows "\<exists>is js. is \<in> (Pow {0..<19}) \<and> js \<in> (Pow {0..<93}) \<and> is \<noteq> {} \<and> (\<Sum>i \<in> is. x i) = (\<Sum>j \<in> js. y j)"
  sorry

end
