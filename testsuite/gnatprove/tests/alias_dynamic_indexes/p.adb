package body P with SPARK_Mode is

   procedure Swap (A, B : in out Integer) is
      T : constant Integer := A;
   begin
      A := B;
      B := T;
   end Swap;

   procedure Swap_Ok (X : in out Arr; I, J : Positive) is
      X0 : constant Arr := X with Ghost;
   begin
      Swap (X (I), X (J));
      pragma Assert (X (I) = X0 (J) and X (J) = X0 (I));
   end Swap_Ok;

   procedure Swap_Bad (X : in out Arr; I, J : Positive) is
   begin
      Swap (X (I), X (J)); --  @ASSERT:FAIL
   end Swap_Bad;

   procedure Swap_Matrix (M : in out Matrix; I, J, K, L : Positive) is
   begin
      Swap (M (I, K), M (J, L));
   end Swap_Matrix;

   procedure Swap_Components (X : in out Rec_Arr; I, J : Positive) is
   begin
      Swap (X (I).F, X (J).F);
   end Swap_Components;

   procedure Swap_Other_Components (X : in out Rec_Arr; I, J : Positive) is
   begin
      Swap (X (I).F, X (J).G);
   end Swap_Other_Components;

   procedure Inc_All (S : in out Arr; V : in out Integer) is
   begin
      for E of S loop
         E := 0;
      end loop;
      V := 0;
   end Inc_All;

   procedure Slice_And_Index (X : in out Arr; I : Positive) is
   begin
      Inc_All (X (1 .. 3), X (I));
   end Slice_And_Index;

end P;
