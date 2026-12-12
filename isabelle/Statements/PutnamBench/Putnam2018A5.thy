(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), isabelle/putnam_2018_a5.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam2018A5; only the comments are removed. *)
theory Putnam2018A5
  imports Complex_Main "HOL-Analysis.Derivative"
begin


theorem putnam_2018_a5:
  fixes f :: "real\<Rightarrow>real"
  assumes f_diff : "\<forall>n. (deriv^^n) f differentiable_on UNIV"
    and f0 : "f 0 = 0"
    and f1 : "f 1 = 1"
    and fpos : "\<forall>x. f x \<ge> 0"
  shows "\<exists>n > 0. \<exists>x::real. (deriv^^n) f x < 0"
  sorry

end
