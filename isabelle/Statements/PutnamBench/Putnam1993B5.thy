(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit a635813f5edf297d928f9bd5ef8324a26bdde09c), isabelle/putnam_1993_b5.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam1993B5; only the comments are removed. *)
theory Putnam1993B5
  imports Complex_Main "HOL-Analysis.Linear_Algebra"
begin


theorem putnam_1993_b5:
  fixes pdist::"(real \<times> real) \<Rightarrow> (real \<times> real) \<Rightarrow> (real \<times> real) \<Rightarrow> (real \<times> real) \<Rightarrow> bool"
  defines "pdist \<equiv> \<lambda>A. \<lambda>B. \<lambda>C. \<lambda>D. (dist A B) \<in> \<int> \<and> (dist A C) \<in> \<int> \<and> (dist A D) \<in> \<int> \<and>
    (dist B C) \<in> \<int> \<and> (dist B D) \<in> \<int> \<and> (dist C D) \<in> \<int> \<and> 
    odd (round (dist A B)) \<and> odd (round (dist A C)) \<and> odd (round (dist A D)) \<and> 
    odd (round (dist B C)) \<and> odd (round (dist B D)) \<and> odd (round (dist C D))"
  shows "\<not>(\<exists>A B C D. pdist A B C D)"
  sorry

end
