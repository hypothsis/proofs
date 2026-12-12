(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), isabelle/putnam_2000_a2.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam2000A2; only the comments are removed. *)
theory Putnam2000A2
  imports Complex_Main
begin


definition sum_of_squares:: "int \<Rightarrow> bool" where
  "sum_of_squares n \<equiv> \<exists>a b::int. n = a^2 + b^2"

theorem putnam_2000_a2:
  shows "\<forall>n :: int. \<exists>m::int. m > n \<and> 
    sum_of_squares m \<and> sum_of_squares (m+1) \<and> sum_of_squares (m+2)"
  sorry

end
