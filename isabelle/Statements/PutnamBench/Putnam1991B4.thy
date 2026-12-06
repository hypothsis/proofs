(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), isabelle/putnam_1991_b4.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1991B4; only the comments are removed. *)
theory Putnam1991B4
  imports Complex_Main "HOL-Computational_Algebra.Primes" "HOL-Number_Theory.Cong"
begin


theorem putnam_1991_b4:
  fixes p :: nat
  assumes podd: "odd p"
  and pprime: "prime p"
  shows "[(\<Sum> j = 0 .. p. (p choose j) * ((p + j) choose j)) = 2 ^ p + 1] (mod p ^ 2)"
  sorry

end
