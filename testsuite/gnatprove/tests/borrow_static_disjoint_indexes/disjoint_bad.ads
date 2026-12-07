package Disjoint_Bad with SPARK_Mode is
   type Int_Ptr is access Integer;
   type Arr is array (Positive range <>) of Int_Ptr;
   subtype Shifted is Arr (2 .. 11);

   procedure Same_Index (X : in out Arr)
   with Pre => X'First = 1 and X'Last = 10;

   procedure Whole_Array (X : in out Arr)
   with Pre => X'First = 1 and X'Last = 10;

   --  Shifted (X) (2) designates X (1)

   procedure Through_Conversion (X : in out Arr)
   with Pre => X'First = 1 and X'Last = 10;
end Disjoint_Bad;
