From AAC_tactics Require Import AAC.

Section base.
  Context {X} {R} {E: Equivalence R}
  {plus}
  {plus_A: @Associative X R plus }
  {plus_Proper :Proper (R ==> R ==> R) plus}.

  Notation "x == y"  := (R x y) (at level 70).
  Notation "x + y"   := (plus x y) (at level 50, left associativity).

  Variables a b c : X.
   
  Goal (a+b)+c == a+(b+c).
  Proof.
    aac_reflexivity.
  Qed.
End base.

