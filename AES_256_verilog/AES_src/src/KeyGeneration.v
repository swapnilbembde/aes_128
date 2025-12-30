`timescale 1ns / 1ps

module KeyGeneration(rn,rc,key,kout);
    
  input [2:0]rc;
  input [3:0]rn;
  input [255:0]key;
  output [127:0] kout;

  wire [31:0] w0,w1,w2,w3,w4,w5,w6,w7, gw7;

  assign w7 = key[31:0];
  assign w6 = key[63:32];
  assign w5 = key[95:64];
  assign w4 = key[127:96];
  assign w3 = key[159:128];
  assign w2 = key[191:160];
  assign w1 = key[223:192];
  assign w0 = key[255:224];

  g g0(.in(w7), .rc(rc), .out(gw7));

  wire [31:0] w8,w9,w10,w11,w12,w13,w14,w15, hw11;
  assign w8 = w0 ^ gw7;
  assign w9 = w8 ^ w1;
  assign w10 = w9 ^ w2;
  assign w11 = w10 ^ w3;

  h h0(.in(w11), .out(hw11));

  assign w12 = hw11 ^ w4;
  assign w13 = w12 ^ w5;
  assign w14 = w13 ^ w6;
  assign w15 = w14 ^ w7;

  reg [127:0] kt;

  always@(*)
  begin
    kt = key[127:0];
    if(rn == 4'h0)
    begin
      kt[31:0] = w3;
      kt[63:32] = w2;
      kt[95:64] = w1;
      kt[127:96] = w0;
    end
    else if(rn == 4'h1)
    begin
      kt[31:0] = w7;
      kt[63:32] = w6;
      kt[95:64] = w5;
      kt[127:96] = w4;
    end
    else if(rn[0] == 0)
    begin
      kt[31:0] = w11;
      kt[63:32] = w10;
      kt[95:64] = w9;
      kt[127:96] = w8;
    end
    else
    begin
      kt[31:0] = w15;
      kt[63:32] = w14;
      kt[95:64] = w13;
      kt[127:96] = w12;
    end
  end  
  assign kout = kt;

endmodule
