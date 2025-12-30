`timescale 1ns / 1ps

module aescipher(nrst, clk, din,k,dout);
    input nrst, clk;
    input [127:0] din;
    input [255:0] k;
    output reg [127:0] dout;
    
    wire [127:0] ro[0:14];
    wire [127:0] ko[1:13];

	  assign ro[0] = din^k[255:128];

    rnd r1(.rn(4'b0001),.rc(3'b000),.d(ro[0]),.kin(k),.kout(ko[1]),.ro(ro[1]));
    rnd r2(.rn(4'b0010),.rc(3'b000),.d(ro[1]),.kin(k),.kout(ko[2]),.ro(ro[2]));
    rnd r3(.rn(4'b0011),.rc(3'b000),.d(ro[2]),.kin(k),.kout(ko[3]),.ro(ro[3]));
    rnd r4(.rn(4'b0100),.rc(3'b001),.d(ro[3]),.kin({ko[2], ko[3]}),.kout(ko[4]),.ro(ro[4]));
    rnd r5(.rn(4'b0101),.rc(3'b001),.d(ro[4]),.kin({ko[2], ko[3]}),.kout(ko[5]),.ro(ro[5]));
    rnd r6(.rn(4'b0110),.rc(3'b010),.d(ro[5]),.kin({ko[4], ko[5]}),.kout(ko[6]),.ro(ro[6]));
    rnd r7(.rn(4'b0111),.rc(3'b010),.d(ro[6]),.kin({ko[4], ko[5]}),.kout(ko[7]),.ro(ro[7]));
    rnd r8(.rn(4'b1000),.rc(3'b011),.d(ro[7]),.kin({ko[6], ko[7]}),.kout(ko[8]),.ro(ro[8]));
    rnd r9(.rn(4'b1001),.rc(3'b011),.d(ro[8]),.kin({ko[6], ko[7]}),.kout(ko[9]),.ro(ro[9]));
    rnd r10(.rn(4'b1010),.rc(3'b100),.d(ro[9]),.kin({ko[8], ko[9]}),.kout(ko[10]),.ro(ro[10]));
    rnd r11(.rn(4'b1011),.rc(3'b100),.d(ro[10]),.kin({ko[8], ko[9]}),.kout(ko[11]),.ro(ro[11]));
    rnd r12(.rn(4'b1100),.rc(3'b101),.d(ro[11]),.kin({ko[10], ko[11]}),.kout(ko[12]),.ro(ro[12]));
    rnd r13(.rn(4'b1101),.rc(3'b101),.d(ro[12]),.kin({ko[10], ko[11]}),.kout(ko[13]),.ro(ro[13]));
    rndlast r14(.rn(4'b1110),.rc(3'b110),.rin(ro[13]),.kin({ko[12], ko[13]}),.fout(ro[14]));
    
    always@(posedge clk)
    begin
      if (!nrst)
        dout = 128'd0;
      else
        dout = ro[14];
    end
    
endmodule
