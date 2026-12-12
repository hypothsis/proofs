(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), isabelle/putnam_1977_a5.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1977A5; only the comments are removed. *)
theory Putnam1977A5
  imports Complex_Main "HOL-Number_Theory.Cong"
begin


theorem putnam_1977_a5:
  fixes p m n::nat
  assumes hp : "prime p"
    and hmgen : "m \<ge> n"
  shows "[(p*m) choose (p * n) = m choose n] (mod p)"
  sorry

end
