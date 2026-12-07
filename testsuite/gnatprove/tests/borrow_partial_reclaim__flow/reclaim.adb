package body Reclaim with SPARK_Mode is

   procedure Deref_OK (X : not null access R; Y : Integer) is
      B : access Integer := X.F;
   begin
      X.G := Y;
      if B /= null then
         B.all := 1;
      end if;
   end Deref_OK;

   procedure Deref_Bad (X : not null access R; Y : Integer) is
      B : access Integer := X.F;
   begin
      X.G := Y;
      if B /= null then
         B.all := 1;
      end if;
   end Deref_Bad;

   procedure Index_OK (X : in out Arr; Y : Integer) is
      B : access Integer := X (1);
   begin
      X (2) := new Integer'(Y);
      B.all := 1;
   end Index_OK;

   procedure Index_Bad (X : in out Arr; Y : Integer) is
      B : access Integer := X (1);
   begin
      X (2) := new Integer'(Y);
      B.all := 1;
   end Index_Bad;

end Reclaim;
