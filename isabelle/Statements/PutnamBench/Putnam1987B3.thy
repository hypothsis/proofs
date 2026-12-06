(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), isabelle/putnam_1987_b3.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1987B3; only the comments are removed. *)
theory Putnam1987B3
  imports Complex_Main "HOL-Algebra.Ring"
begin


theorem putnam_1987_b3:
  fixes F :: "'f :: field"
  assumes hF : "(1 :: 'f) + 1 \<noteq> 0"
  shows "{(x :: 'f, y :: 'f). x^2 + y^2 = 1} = {(1, 0)} \<union> {s :: 'f \<times> 'f. \<exists> r \<in> {r' :: 'f. r' ^ 2 \<noteq> -1}. s = ((r ^ 2 - 1) / (r ^ 2 + 1), (2 * r) / (r ^ 2 + 1))}"
  sorry

end
