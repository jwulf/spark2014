package Reclaim with SPARK_Mode is
   type Int_Ptr is access Integer;
   type R is record
      F : Int_Ptr;
      G : Integer;
   end record;
   type Arr is array (1 .. 10) of Int_Ptr;

   --  The update of another part of the borrowed object during the borrow
   --  must be visible in dependencies after the borrow ends.

   procedure Deref_OK (X : not null access R; Y : Integer)
   with Global => null, Depends => (X => (X, Y));

   procedure Deref_Bad (X : not null access R; Y : Integer)
   with Global => null, Depends => (X => X, null => Y);

   procedure Index_OK (X : in out Arr; Y : Integer)
   with
     Global  => null,
     Depends => (X => (X, Y)),
     Pre     => X (1) /= null and X (2) = null;

   procedure Index_Bad (X : in out Arr; Y : Integer)
   with
     Global  => null,
     Depends => (X => X, null => Y),
     Pre     => X (1) /= null and X (2) = null;
end Reclaim;
