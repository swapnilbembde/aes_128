`timescale 1ns / 1ps

module rndlast(rn,rc,rin,kin,fout);

input [2:0]rc;
input [3:0]rn;
input [127:0]rin;
input [255:0]kin;
output [127:0]fout;

wire [127:0] sb,sr,mcl,kout;

KeyGeneration t0(.rn(rn), .rc(rc),.key(kin),.kout(kout));
subbytes t1(rin,sb);
shiftrow t2(sb,sr);
assign fout= kout^sr;

endmodule
