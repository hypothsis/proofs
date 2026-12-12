(* From PutnamBench (https://github.com/trishullab/PutnamBench, commit 5fb50bbcdc24954889e571005dee91c199384360), isabelle/putnam_2001_a1.thy, under the Apache License 2.0. Vendored by Thesis as the theory Putnam2001A1; only the comments are removed. *)
theory Putnam2001A1
  imports Complex_Main
begin


theorem putnam_2001_a1:
  fixes op :: "'a => 'a => 'a"
  assumes hop : "\<forall>a b :: 'a. op (op a b) a = b"
  shows "\<forall>a b :: 'a. op a (op b a) = b"
  sorry

end
