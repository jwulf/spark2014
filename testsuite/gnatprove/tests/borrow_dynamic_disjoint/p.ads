package P with SPARK_Mode is

   type Int_Acc is not null access Integer;
   type Arr is array (Positive range <>) of Int_Acc;
   type Arr_Acc is not null access Arr;
   type Matrix is array (Positive range <>) of Arr_Acc;

   --  Proved: I /= J by precondition

   procedure Two_Borrows (X : in out Arr; I, J : Positive)
   with Pre => I in X'Range and J in X'Range and I /= J;

   --  Not proved: I and J may be equal

   procedure Two_Borrows_Bad (X : in out Arr; I, J : Positive)
   with Pre => I in X'Range and J in X'Range;

   --  Proved: assignment to a disjoint component during the borrow

   procedure Assign_Other (X : in out Arr; I, J : Positive)
   with Pre => I in X'Range and J in X'Range and I < J;

   --  Proved: call on a disjoint component during the borrow

   procedure Call_Other (X : in out Arr; I, J : Positive)
   with Pre => I in X'Range and J in X'Range and I > J;

   --  Proved: nested indexes, disjoint on either index

   procedure Nested (M : in out Matrix; I, J, K, L : Positive)
   with
     Pre =>
       I in M'Range
       and then J in M'Range
       and then K in M (I)'Range
       and then L in M (J)'Range
       and then (I /= J or K /= L);

end P;
