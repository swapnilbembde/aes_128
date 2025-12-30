`timescale 1ns / 1ps

module aescipher(nrst, clk, din,k,dout);
    input nrst, clk;
    input [127:0] din;
    input [255:0] k;
    output reg [127:0] dout;
    
    wire [127:0] ro[0:14];
    wire [127:0] ko[1:13];
    
    reg [127:0] ror[1:13];
    reg [127:0] kor[1:13];
    reg [127:0] kor2[1:13];
    reg [127:0] kor3[1:13];
    reg[255:0] k1, k2;
	  assign ro[0] = din^k[255:128];

    rnd r1(.rn(4'b0001),.rc(3'b000),.d(ro[0]),.kin(k),.kout(ko[1]),.ro(ro[1]));
    rnd r2(.rn(4'b0010),.rc(3'b000),.d(ror[1]),.kin(k1),.kout(ko[2]),.ro(ro[2]));
    rnd r3(.rn(4'b0011),.rc(3'b000),.d(ror[2]),.kin(k2),.kout(ko[3]),.ro(ro[3]));
    rnd r4(.rn(4'b0100),.rc(3'b001),.d(ror[3]),.kin({kor2[2], kor[3]}),.kout(ko[4]),.ro(ro[4]));
    rnd r5(.rn(4'b0101),.rc(3'b001),.d(ror[4]),.kin({kor3[2], kor2[3]}),.kout(ko[5]),.ro(ro[5]));
    rnd r6(.rn(4'b0110),.rc(3'b010),.d(ror[5]),.kin({kor2[4], kor[5]}),.kout(ko[6]),.ro(ro[6]));
    rnd r7(.rn(4'b0111),.rc(3'b010),.d(ror[6]),.kin({kor3[4], kor2[5]}),.kout(ko[7]),.ro(ro[7]));
    rnd r8(.rn(4'b1000),.rc(3'b011),.d(ror[7]),.kin({kor2[6], kor[7]}),.kout(ko[8]),.ro(ro[8]));
    rnd r9(.rn(4'b1001),.rc(3'b011),.d(ror[8]),.kin({kor3[6], kor2[7]}),.kout(ko[9]),.ro(ro[9]));
    rnd r10(.rn(4'b1010),.rc(3'b100),.d(ror[9]),.kin({kor2[8], kor[9]}),.kout(ko[10]),.ro(ro[10]));
    rnd r11(.rn(4'b1011),.rc(3'b100),.d(ror[10]),.kin({kor3[8], kor2[9]}),.kout(ko[11]),.ro(ro[11]));
    rnd r12(.rn(4'b1100),.rc(3'b101),.d(ror[11]),.kin({kor2[10], kor[11]}),.kout(ko[12]),.ro(ro[12]));
    rnd r13(.rn(4'b1101),.rc(3'b101),.d(ror[12]),.kin({kor3[10], kor2[11]}),.kout(ko[13]),.ro(ro[13]));
    rndlast r14(.rn(4'b1110),.rc(3'b110),.rin(ror[13]),.kin({kor2[12], kor[13]}),.fout(ro[14]));
    
    integer i;

    always@(posedge clk)
    begin
      if (!nrst)
      begin
        for(i = 1; i <= 13; i = i + 1)
        begin
          ror[i] = 0;
          kor[i] = 0;
          kor2[i] = 0;
          kor3[i] = 0;
        end
        k1 = 0;
        k2 = 0;
        dout = 128'd0;
      end
      else
      begin
        for(i = 1; i <= 13; i = i + 1)
        begin
          kor3[i] = kor2[i];
          kor2[i] = kor[i];
          kor[i] = ko[i];
          ror[i] = ro[i];
        end
        k2 = k1;
        k1 = k;
        dout = ro[14];
      end
    end
    
endmodule
