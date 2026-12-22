\m5_TLV_version 1d: tl-x.org
\m5
   
   // ============================================
   // Welcome, new visitors! Try the "Learn" menu.
   // ============================================
   
   //use(m5-1.0)   /// uncomment to use M5 macro library.
\SV
   // Macro providing required top-level module definition, random
   // stimulus support, and Verilator config.
   m5_makerchip_module   // (Expanded in Nav-TLV view.)
\TLV
   |calc
      @0
         $a[7:0] = 8'd25;
         $b[7:0] = 8'd4;
         $c[7:0] = 8'd7;
         $d[7:0] = 8'd18;
         $valid_in = 1'b1;

      @1
         $product[15:0] = $a * $b;
         $valid_s1 = $valid_in;

      @2
         $y[15:0] = $product + $c;
         $valid_out = $valid_s1;

   *passed = $valid_out && ($y == 16'd107);
   *failed = 1'b0;

\SV
endmodule