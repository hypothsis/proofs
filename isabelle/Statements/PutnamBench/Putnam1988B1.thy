(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), isabelle/putnam_1988_b1.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1988B1; only the comments are removed. *)
theory Putnam1988B1
  imports Complex_Main
begin


theorem putnam_1988_b1:
  shows "\<forall> (a :: int) \<ge> 2. \<forall> (b :: int) \<ge> 2. \<exists> x y z:: int. x > 0 \<and> y > 0 \<and> z > 0 \<and>  a * b = x * y + x * z + y * z + 1"
  sorry

end
