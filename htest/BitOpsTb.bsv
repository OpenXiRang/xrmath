package BitOpsTb;

import BitOps::*;

(* synthesize *)
module mkBitOpsTb(Empty);
  Reg#(Bit#(8)) cyc <- mkReg(0);
  Reg#(Bool) ok <- mkReg(True);

  rule step;
    Bit#(8) g = binToGray(cyc);
    Bit#(8) b = grayToBin(g);
    if (b != cyc) begin
      $display("FAIL gray roundtrip cyc=%h g=%h b=%h", cyc, g, b);
      ok <= False;
    end
    Bit#(8) gn = binToGray(cyc + 1);
    if (!isOneHot(g ^ gn)) begin
      $display("FAIL gray adjacency cyc=%h g=%h gn=%h", cyc, g, gn);
      ok <= False;
    end
    if (cyc == 8'hFF) begin
      if (popcount(8'hA5) != 4'd4 || popcount(8'h00) != 4'd0 || popcount(8'hFF) != 4'd8) begin
        $display("FAIL popcount");
        $finish(1);
      end
      if (bitRev(8'hB2) != 8'h4D || !isOneHot(8'h10) || isOneHot(8'h00) || isOneHot(8'h12)) begin
        $display("FAIL bitRev/isOneHot");
        $finish(1);
      end
      if (!ok) $finish(1);
      $display("PASS BitOpsTb: gray roundtrip/adjacency + popcount + bitRev + isOneHot passed");
      $finish(0);
    end
    cyc <= cyc + 1;
  endrule
endmodule

endpackage
