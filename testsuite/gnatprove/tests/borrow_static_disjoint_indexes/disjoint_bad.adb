package body Disjoint_Bad with SPARK_Mode is

   --  Same static index: rejected

   procedure Same_Index (X : in out Arr) is
      B1 : access Integer := X (1);
      B2 : access Integer := X (1);
   begin
      null;
   end Same_Index;

   --  Whole array while a component is borrowed: rejected

   procedure Whole_Array (X : in out Arr) is
      B1 : access Integer := X (1);
   begin
      X := (others => null);
   end Whole_Array;

   --  Indexes through a conversion, which may slide bounds: conservatively
   --  rejected.

   procedure Through_Conversion (X : in out Arr) is
      B1 : access Integer := X (1);
      B2 : access Integer := Shifted (X) (2);
   begin
      null;
   end Through_Conversion;

end Disjoint_Bad;
