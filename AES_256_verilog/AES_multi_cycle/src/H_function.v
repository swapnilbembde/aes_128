`timescale 1ns / 1ps

module h(in,out);
    
    input [31:0] in;
    output [31:0] out;

    wire [7:0] iv0,iv1,iv2,iv3;
    assign iv0 = in[31:24];
    assign iv1 = in[23:16];
    assign iv2 = in[15:8];
    assign iv3 = in[7:0];

    wire [7:0] v0,v1,v2,v3;

    sbox a1(.a(iv0),.c(v0));
    sbox a2(.a(iv1),.c(v1));
    sbox a3(.a(iv2),.c(v2));
    sbox a4(.a(iv3),.c(v3));

    assign out[7:0] = v3;
    assign out[15:8] = v2;
    assign out[23:16] = v1;
    assign out[31:24] = v0;


endmodule