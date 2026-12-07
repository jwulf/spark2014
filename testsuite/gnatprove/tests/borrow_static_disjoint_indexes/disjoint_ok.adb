package body Disjoint_OK with SPARK_Mode is

   --  Borrowing two components at statically different indexes is accepted.
   --  Both updates are visible after the borrows end.

   procedure Two_Borrows (X : in out Arr) is
      B1 : access Integer := X (1);
      B2 : access Integer := X (2);
   begin
      B1.all := 1;
      B2.all := 2;
   end Two_Borrows;

   --  Updating a component while another one is borrowed is accepted, and
   --  the update is preserved when the borrow ends.

   procedure Borrow_And_Assign (X : in out Arr) is
      B1 : access Integer := X (1);
   begin
      X (2) := new Integer'(2);
      B1.all := 1;
   end Borrow_And_Assign;

   --  Reading a component while another one is borrowed is accepted

   procedure Borrow_And_Read (X : in out Arr) is
      B1 : access Integer := X (1);
   begin
      B1.all := X (2).all;
   end Borrow_And_Read;

   --  Observing a component while another one is borrowed is accepted

   procedure Borrow_And_Observe (X : in out Arr) is
      B1 : access Integer := X (1);
      O2 : access constant Integer := X (2);
   begin
      B1.all := O2.all;
   end Borrow_And_Observe;

   --  Indexes differing in one dimension are disjoint

   procedure Two_Borrows_Matrix (M : in out Matrix) is
      B1 : access Integer := M (1, 1);
      B2 : access Integer := M (1, 2);
   begin
      B1.all := 1;
      B2.all := 2;
   end Two_Borrows_Matrix;

end Disjoint_OK;
