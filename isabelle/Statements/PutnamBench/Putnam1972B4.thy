(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), isabelle/putnam_1972_b4.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1972B4; only the comments are removed. *)
theory Putnam1972B4
  imports Complex_Main "HOL-Computational_Algebra.Polynomial"
begin


theorem putnam_1972_b4:
  fixes n :: nat
  assumes hn: "n > 1"
  shows "\<exists>P::int poly poly poly. \<forall>x::int. x = poly (poly (poly P (monom (monom (x + x^(n+2)) 0) 0)) (monom (x^(n+1)) 0)) (x^n)"
  sorry

end
