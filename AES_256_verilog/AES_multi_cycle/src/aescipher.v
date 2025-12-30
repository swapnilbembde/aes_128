`timescale 1ns / 1ps

module aescipher(nrst, start, clk, din, k, dout, done);
    input nrst, clk;
    input [127:0] din;
    input [255:0] k;
    input start;
    output [127:0] dout;
    output reg done;    
    
    localparam IDLE   = 0;
    localparam BUSY   = 1;
    localparam FINISH = 2;

    wire [127:0] r0_out;
    wire [127:0] rnd_out;
    wire [127:0] ktemp_out;
    reg [127:0] ktemp_out_reg;
    wire [127:0] ktemp_in;
    reg  [127:0] rnd_out_reg;
    reg  [255:0] key_out_reg;
    wire [127:0] rnd_in;
    wire [255:0] key_in;
    integer state, nxt_state;
    reg  [3:0] cntr;
    reg [3:0] cpp;


    //----------------
    // Initial ARK
    //----------------
	  assign r0_out = din ^ k[255:128];
  //------------------------------------
    // COMBINATIONAL PART OF STATE MACHINE
    //------------------------------------
    always @(*)
    begin 
      done = 0;
      nxt_state = state;
      case (state)
        IDLE:
        begin
          if (start)
            nxt_state = BUSY;
        end
        BUSY:
        begin
          if (cntr == 4'b1101)
            nxt_state = FINISH;
        end
        default:
        begin
          if(state == FINISH)
            done = 1'b1;
          nxt_state = IDLE;
        end
      endcase
    end
    
    //------------------------------------
    // SEQUENTIAL PART OF STATE MACHINE
    //------------------------------------
    always@(posedge clk)
    begin
      if (nrst == 0)
      begin
        state = IDLE;
        cntr = 4'b0000;
      end
      else
      begin
        rnd_out_reg = rnd_out;
        if(cntr < 2)
          key_out_reg = key_in;
        else if(cntr[0] == 1)
          key_out_reg = key_in;
        else
          key_out_reg = {ktemp_out_reg, ktemp_out};
        ktemp_out_reg = ktemp_out;
        if (state <= BUSY)
          cntr = cntr + 1;
        state = nxt_state;
        if (state == IDLE)
        begin
          cntr = (cntr + 1) % 15;
        end
      end
    end

    assign rnd_in = cntr ? rnd_out_reg : r0_out;
    assign key_in = cntr ? key_out_reg : k;
    assign ktemp_in = ktemp_out_reg;
    always@(*)
      cpp = cntr + 1;
    rnd r1(.rn(cpp),.rc(rc(cpp)),.d(rnd_in),.kin(key_in),.kout(ktemp_out),.ro(rnd_out));    
    assign dout = rnd_out_reg;


    function [2:0]	rc;
    input	[3:0]	rn;
    case(rn)
        4'b0001: rc=3'b000;
        4'b0010: rc=3'b000;
        4'b0011: rc=3'b000;
        4'b0100: rc=3'b001;
        4'b0101: rc=3'b001;
        4'b0110: rc=3'b010;
        4'b0111: rc=3'b010;
        4'b1000: rc=3'b011;
        4'b1001: rc=3'b011;
        4'b1010: rc=3'b100;
        4'b1011: rc=3'b100;
        4'b1100: rc=3'b101;
        4'b1101: rc=3'b101;
        4'b1110: rc=3'b110;
        default: rc=3'b000;
    endcase

  endfunction

endmodule

    // rnd r1(.rn(4'b0001),.rc(3'b000),.d(ro[0]),.kin(k),.kout(ko[1]),.ro(ro[1]));
    // rnd r2(.rn(4'b0010),.rc(3'b000),.d(ro[1]),.kin(k),.kout(ko[2]),.ro(ro[2]));
    // rnd r3(.rn(4'b0011),.rc(3'b000),.d(ro[2]),.kin(k),.kout(ko[3]),.ro(ro[3]));
    // rnd r4(.rn(4'b0100),.rc(3'b001),.d(ro[3]),.kin({ko[2], ko[3]}),.kout(ko[4]),.ro(ro[4]));
    // rnd r5(.rn(4'b0101),.rc(3'b001),.d(ro[4]),.kin({ko[2], ko[3]}),.kout(ko[5]),.ro(ro[5]));
    // rnd r6(.rn(4'b0110),.rc(3'b010),.d(ro[5]),.kin({ko[4], ko[5]}),.kout(ko[6]),.ro(ro[6]));
    // rnd r7(.rn(4'b0111),.rc(3'b010),.d(ro[6]),.kin({ko[4], ko[5]}),.kout(ko[7]),.ro(ro[7]));
    // rnd r8(.rn(4'b1000),.rc(3'b011),.d(ro[7]),.kin({ko[6], ko[7]}),.kout(ko[8]),.ro(ro[8]));
    // rnd r9(.rn(4'b1001),.rc(3'b011),.d(ro[8]),.kin({ko[6], ko[7]}),.kout(ko[9]),.ro(ro[9]));
    // rnd r0(.rn(4'b1010),.rc(3'b100),.d(ro[9]),.kin({ko[8], ko[9]}),.kout(ko[10]),.ro(ro[10]));
    // rnd r1(.rn(4'b1011),.rc(3'b100),.d(ro[10]),.kin({ko[8], ko[9]}),.kout(ko[11]),.ro(ro[11]));
    // rnd r2(.rn(4'b1100),.rc(3'b101),.d(ro[11]),.kin({ko[10], ko[11]}),.kout(ko[12]),.ro(ro[12]));
    // rnd r3(.rn(4'b1101),.rc(3'b101),.d(ro[12]),.kin({ko[10], ko[11]}),.kout(ko[13]),.ro(ro[13]));
    // rnd r4(.rn(4'b1110),.rc(3'b110),.rin(ro[13]),.kin({ko[12], ko[13]}),.fout(ro[14]));
    
    // always@(posedge clk)
    // begin
    //   if (!nrst)
    //     dout = 128'd0;
    //   else
    //     dout = ro[14];
    // end
    
