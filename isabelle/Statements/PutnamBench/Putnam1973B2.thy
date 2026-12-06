(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), isabelle/putnam_1973_b2.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1973B2; only the comments are removed. *)
theory Putnam1973B2
  imports Complex_Main
begin


theorem putnam_1973_b2:
  fixes z :: complex
  assumes hzrat: "\<exists>q1 q2::rat. Re z = q1 \<and> Im z = q2"
  and hznorm: "norm z = 1"
  shows "\<forall>n::int. (\<exists>q::rat. norm (z powi (2*n) - 1) = q)"
  sorry

end
