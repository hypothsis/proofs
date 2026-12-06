(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), isabelle/putnam_2018_b2.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam2018B2; only the comments are removed. *)
theory Putnam2018B2
  imports Complex_Main
begin


theorem putnam_2018_b2:
  fixes n :: nat and f_n :: "complex \<Rightarrow> complex" and z :: complex
  defines "f_n \<equiv> \<lambda>x::complex. \<Sum>i=0..(n-1). (n - i) * x^i"
  assumes npos: "n > 0" and zunit: "norm(z) \<le> 1"
  shows "f_n(z) \<noteq> 0"
  sorry

end
