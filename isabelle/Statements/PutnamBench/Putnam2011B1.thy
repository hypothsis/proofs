(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), isabelle/putnam_2011_b1.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam2011B1; only the comments are removed. *)
theory Putnam2011B1
  imports Complex_Main
begin


theorem putnam_2011_b1:
  fixes h k :: nat
  assumes hkpos: "h > 0 \<and> k > 0"
  shows "\<forall>\<epsilon>>0. \<exists>m n::nat. m > 0 \<and> n > 0 \<and> \<epsilon> < \<bar>h * sqrt m - k * sqrt n\<bar> \<and> \<bar>h * sqrt m - k * sqrt n\<bar> < 2*\<epsilon>"
  sorry

end
