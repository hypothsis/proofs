(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), isabelle/putnam_1978_b4.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1978B4; only the comments are removed. *)
theory Putnam1978B4
  imports Complex_Main
begin


theorem putnam_1978_b4:
  shows "\<forall>N::real. \<exists> a b c d::int. a > N \<and> b > N \<and> c > N \<and> d > N \<and> a^2 + b^2 + c^2 + d^2 = a*b*c + a*b*d + a*c*d + b*c*d"
  sorry

end
