(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), isabelle/putnam_1966_a1.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1966A1; only the comments are removed. *)
theory Putnam1966A1
  imports Complex_Main
begin


theorem putnam_1966_a1:
  fixes f :: "int \<Rightarrow> int"
  defines "f \<equiv> \<lambda> n :: int. \<Sum> m = 0..n. (if even m then m div 2 else (m - 1) div 2)"
  shows "\<forall> x y :: int. (x > 0 \<and> y > 0 \<and> x > y) \<longrightarrow> x * y = f (x + y) - f (x - y)"
  sorry

end
