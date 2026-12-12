(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), isabelle/putnam_1963_a2.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1963A2; only the comments are removed. *)
theory Putnam1963A2
  imports Complex_Main
begin


theorem putnam_1963_a2:
  fixes f::"nat\<Rightarrow>nat"
  assumes hfpos : "\<forall>n. f n > 0"
    and hfinc : "strict_mono_on {1..} f"
    and hf2 : "f 2 = 2"
    and hfmn : "\<forall>m n. m > 0 \<longrightarrow> n > 0 \<longrightarrow> coprime m n \<longrightarrow> f (m * n) = f m * f n"
  shows "\<forall>n > 0. f n = n"
  sorry

end
