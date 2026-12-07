package Disjoint_OK with SPARK_Mode is
   type Int_Ptr is access Integer;
   type Arr is array (1 .. 10) of Int_Ptr;
   type Matrix is array (1 .. 3, 1 .. 3) of Int_Ptr;

   procedure Two_Borrows (X : in out Arr)
   with
     Pre  => X (1) /= null and X (2) /= null,
     Post => X (1).all = 1 and X (2).all = 2;

   procedure Borrow_And_Assign (X : in out Arr)
   with
     Pre  => X (1) /= null and X (2) = null,
     Post => X (1).all = 1 and X (2).all = 2;

   procedure Borrow_And_Read (X : in out Arr)
   with
     Pre  => X (1) /= null and X (2) /= null,
     Post => X (1).all = X (2).all;

   procedure Borrow_And_Observe (X : in out Arr)
   with
     Pre  => X (1) /= null and X (2) /= null,
     Post => X (1).all = X (2).all;

   procedure Two_Borrows_Matrix (M : in out Matrix)
   with
     Pre  => M (1, 1) /= null and M (1, 2) /= null,
     Post => M (1, 1).all = 1 and M (1, 2).all = 2;
end Disjoint_OK;
