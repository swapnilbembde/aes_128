module rnd(rn,rc,d,kin,kout,ro);

input [2:0]rc;
input [3:0]rn;
input [127:0]d;
input [255:0]kin;
output [127:0]kout;
output [127:0]ro;

wire [127:0] sb,sr,mcl;

KeyGeneration t0(.rn(rn),.rc(rc),.key(kin),.kout(kout));
subbytes t1(d,sb);
shiftrow t2(sb,sr);
mixcolumn t3(sr,mcl);
assign ro = (rn == 4'b1110) ? (kout^sr) : (kout^mcl);

endmodule