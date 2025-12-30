`timescale 1ns / 1ps

module g(in,rc,out);
    
    input [2:0]rc;
    input [31:0] in;
    output [31:0] out;

    wire [31:0] temp;

    wire [7:0] iv0,iv1,iv2,iv3;
    assign iv0 = in[31:24];
    assign iv1 = in[23:16];
    assign iv2 = in[15:8];
    assign iv3 = in[7:0];

    wire [7:0] iiv0,iiv1,iiv2,iiv3;

    assign iiv0 = iv1;
    assign iiv1 = iv2;
    assign iiv2 = iv3;
    assign iiv3 = iv0;

    wire [7:0] v0,v1,v2,v3;

    sbox a1(.a(iiv0),.c(v0));
    sbox a2(.a(iiv1),.c(v1));
    sbox a3(.a(iiv2),.c(v2));
    sbox a4(.a(iiv3),.c(v3));

    assign temp[7:0] = v3;
    assign temp[15:8] = v2;
    assign temp[23:16] = v1;
    assign temp[31:24] = v0;

    assign out = temp ^ rcon(rc);


    function [31:0]	rcon;
    input	[3:0]	rc;
    case(rc)	
        4'h0: rcon=32'h01_00_00_00;
        4'h1: rcon=32'h02_00_00_00;
        4'h2: rcon=32'h04_00_00_00;
        4'h3: rcon=32'h08_00_00_00;
        4'h4: rcon=32'h10_00_00_00;
        4'h5: rcon=32'h20_00_00_00;
        4'h6: rcon=32'h40_00_00_00;
        4'h7: rcon=32'h80_00_00_00;
        4'h8: rcon=32'h1b_00_00_00;
        4'h9: rcon=32'h36_00_00_00;
        default: rcon=32'h00_00_00_00;
    endcase

  endfunction

endmodule