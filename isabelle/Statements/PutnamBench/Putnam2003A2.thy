(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), isabelle/putnam_2003_a2.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam2003A2; only the comments are removed. *)
theory Putnam2003A2
  imports Complex_Main
begin


theorem putnam_2003_a2:
  fixes n::nat and a b::"nat\<Rightarrow>real"
  assumes npos: "n \<ge> 1"
  and abnneg: "\<forall>i \<in> {0..<n}. a i \<ge> 0 \<and> b i \<ge> 0"
  shows "((\<Prod>i=0..<n. a i) powr (1/n)) + ((\<Prod>i=0..<n. b i) powr (1/n)) \<le> ((\<Prod>i=0..<n. (a i + b i)) powr (1/n))"
  sorry

end
