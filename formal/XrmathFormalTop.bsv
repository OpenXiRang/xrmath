package XrmathFormalTop;

import BitOps::*;
import Ecc::*;

interface XrmathFormalIfc;
  (* always_ready *) method Bit#(8)  grayRoundtrip(Bit#(8) x);
  (* always_ready *) method Bit#(8)  grayAdjDiff(Bit#(8) x);
  (* always_ready *) method Bit#(32) ecc32Dec(Bit#(32) d, Bit#(39) errMask);
  (* always_ready *) method Bool     ecc32Ce(Bit#(32) d, Bit#(39) errMask);
  (* always_ready *) method Bool     ecc32Ue(Bit#(32) d, Bit#(39) errMask);
endinterface

(* synthesize *)
module mkXrmathFormalTop(XrmathFormalIfc);
  method Bit#(8) grayRoundtrip(Bit#(8) x) = grayToBin(binToGray(x));
  method Bit#(8) grayAdjDiff(Bit#(8) x)   = binToGray(x) ^ binToGray(x + 1);

  method Bit#(32) ecc32Dec(Bit#(32) d, Bit#(39) errMask);
    match {.dec, .ce, .ue} = eccDecode32(eccEncode32(d) ^ errMask);
    return dec;
  endmethod

  method Bool ecc32Ce(Bit#(32) d, Bit#(39) errMask);
    match {.dec, .ce, .ue} = eccDecode32(eccEncode32(d) ^ errMask);
    return ce;
  endmethod

  method Bool ecc32Ue(Bit#(32) d, Bit#(39) errMask);
    match {.dec, .ce, .ue} = eccDecode32(eccEncode32(d) ^ errMask);
    return ue;
  endmethod
endmodule

endpackage
