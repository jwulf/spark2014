package body P with SPARK_Mode is

   procedure Two_Borrows (X : in out Arr; I, J : Positive) is
      B1 : access Integer := X (I);
      B2 : access Integer := X (J);
   begin
      B1.all := 1;
      B2.all := 2;
   end Two_Borrows;

   procedure Two_Borrows_Bad (X : in out Arr; I, J : Positive) is
      B1 : access Integer := X (I);
      B2 : access Integer := X (J); --  @ASSERT:FAIL
   begin
      B1.all := 1;
      B2.all := 2;
   end Two_Borrows_Bad;

   procedure Assign_Other (X : in out Arr; I, J : Positive) is
      B : access Integer := X (I);
   begin
      X (J).all := 3;
      B.all := 4;
   end Assign_Other;

   procedure Incr (Y : in out Int_Acc) is
   begin
      if Y.all < Integer'Last then
         Y.all := Y.all + 1;
      end if;
   end Incr;

   procedure Call_Other (X : in out Arr; I, J : Positive) is
      B : access Integer := X (I);
   begin
      Incr (X (J));
      B.all := 5;
   end Call_Other;

   procedure Nested (M : in out Matrix; I, J, K, L : Positive) is
      B1 : access Integer := M (I) (K);
      B2 : access Integer := M (J) (L);
   begin
      B1.all := 6;
      B2.all := 7;
   end Nested;

end P;
