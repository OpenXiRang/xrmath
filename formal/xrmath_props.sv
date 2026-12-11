module xrmath_props (
  input logic        clk,
  input logic [7:0]  x8,
  input logic [31:0] d32,
  input logic [5:0]  b1,
  input logic [5:0]  b2
);
  logic [7:0]  gray_rt;
  logic [7:0]  gray_diff;
  logic [38:0] mask1;
  logic [38:0] mask2;
  logic [31:0] dec1;
  logic        ce1, ue1;
  logic [31:0] dec2;
  logic        ce2, ue2;

  always @(*) assume (b1 < 6'd39 && b2 < 6'd39);

  assign mask1 = 39'd1 << b1;
  assign mask2 = (39'd1 << b1) | (39'd1 << b2);

  mkXrmathFormalTop dut_gray (
    .CLK(clk), .RST_N(1'b1),
    .grayRoundtrip_x(x8), .grayRoundtrip(gray_rt),
    .grayAdjDiff_x(x8),   .grayAdjDiff(gray_diff),
    .ecc32Dec_d(d32), .ecc32Dec_errMask(mask1), .ecc32Dec(dec1),
    .ecc32Ce_d(d32),  .ecc32Ce_errMask(mask1),  .ecc32Ce(ce1),
    .ecc32Ue_d(d32),  .ecc32Ue_errMask(mask1),  .ecc32Ue(ue1)
  );

  mkXrmathFormalTop dut_ecc2 (
    .CLK(clk), .RST_N(1'b1),
    .grayRoundtrip_x(x8), .grayRoundtrip(),
    .grayAdjDiff_x(x8),   .grayAdjDiff(),
    .ecc32Dec_d(d32), .ecc32Dec_errMask(mask2), .ecc32Dec(dec2),
    .ecc32Ce_d(d32),  .ecc32Ce_errMask(mask2),  .ecc32Ce(ce2),
    .ecc32Ue_d(d32),  .ecc32Ue_errMask(mask2),  .ecc32Ue(ue2)
  );

  always @(*) begin
    p_gray_inv:  assert (gray_rt == x8);
    p_gray_1bit: assert (gray_diff != 8'd0 && (gray_diff & (gray_diff - 8'd1)) == 8'd0);
    p_ecc_1bit:  assert (ce1 == 1'b1 && ue1 == 1'b0 && dec1 == d32);
    if (b1 != b2) begin
      p_ecc_2bit: assert (ce2 == 1'b0 && ue2 == 1'b1);
    end
  end
endmodule
