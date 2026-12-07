package P with SPARK_Mode is

   type Arr is array (Positive range <>) of Integer;
   type Matrix is array (Positive range <>, Positive range <>) of Integer;

   type Rec is record
      F, G : Integer;
   end record;
   type Rec_Arr is array (Positive range <>) of Rec;

   procedure Swap (A, B : in out Integer)
   with Post => A = B'Old and B = A'Old;

   --  Proved: I /= J by precondition

   procedure Swap_Ok (X : in out Arr; I, J : Positive)
   with Pre => I in X'Range and J in X'Range and I /= J;

   --  Not proved: I and J may be equal

   procedure Swap_Bad (X : in out Arr; I, J : Positive)
   with Pre => I in X'Range and J in X'Range;

   --  Proved: rows or columns differ

   procedure Swap_Matrix (M : in out Matrix; I, J, K, L : Positive)
   with
     Pre =>
       I in M'Range (1)
       and then J in M'Range (1)
       and then K in M'Range (2)
       and then L in M'Range (2)
       and then (I /= J or K /= L);

   --  Proved: components of different elements

   procedure Swap_Components (X : in out Rec_Arr; I, J : Positive)
   with Pre => I in X'Range and J in X'Range and I < J;

   --  Not aliased whatever I and J: different components

   procedure Swap_Other_Components (X : in out Rec_Arr; I, J : Positive)
   with Pre => I in X'Range and J in X'Range;

   --  Unchanged: slice against component is left to flow analysis

   procedure Slice_And_Index (X : in out Arr; I : Positive)
   with Pre => X'First = 1 and X'Last = 10 and I in 4 .. 10;

end P;
