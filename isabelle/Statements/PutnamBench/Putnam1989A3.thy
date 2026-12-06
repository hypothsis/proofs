(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), isabelle/putnam_1989_a3.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1989A3; only the comments are removed. *)
theory Putnam1989A3
  imports Complex_Main
begin


theorem putnam_1989_a3:
  fixes z :: complex
  assumes hz: "11 * z ^ 10 + 10 * \<i> * z ^ 9 + 10 * \<i> * z - 11 = 0"
  shows "norm z = 1"
  sorry

end
