`timescale 1ns / 1ps

module AES_TB;

	reg [255:0] kt;
	reg [127:0] pt;
	reg [127:0] expected;
	wire [127:0] ct;
	reg nrst;
	reg clk = 0;

	aescipher u1(.clk(clk), .nrst(nrst), .din(pt),.k(kt),.dout(ct));

	initial
	begin
		nrst = 0;
		#2 nrst = 1;
	end      

	initial
	begin
		clk = 0;
		for(;;)
		#1 clk = !clk;
	end      

	initial
	begin
		kt = 256'h 603deb1015ca71be2b73aef0857d77811f352c073b6108d72d9810a30914dff4;
		
		pt = 128'h 6bc1bee22e409f96e93d7e117393172a;
		expected = 128'h f3eed1bdb5d2a03c064b5a7e3db181f8;
		#30;
		if (ct == expected)
			$display("1 PASS");
		else
			$display("1 FAIL %h", ct);
		
		pt = 128'h 6bc0bce12a459991e134741a7f9e1925;
		expected = 128'h f58c4c04d6e5f1ba779eabfb5f7bfbd6;
		#20;
		if (ct == expected)
			$display("2 PASS");
		else
			$display("2 FAIL %h", ct);
		
		pt = 128'h 000102030405060708090a0b0c0d0e0f;
		expected = 128'h b7bf3a5df43989dd97f0fa97ebce2f4a;
		#20;
		if (ct == expected)
			$display("3 PASS");
		else
			$display("3 FAIL %h", ct);
		pt = 128'h 00020406080a0c0e10121416181a1c1f;
		expected = 128'h ee93d380e0f01117fffd78017599514a;
		#20;
		if (ct == expected)
			$display("4 PASS");
		else
			$display("4 FAIL %h", ct);



		kt = 256'h f3eed1bdb5d2a03c064b5a7e3db181f81f352c073b6108d72d9810a30914dff4;
		    
		pt = 128'h 6bc1bee22e409f96e93d7e117393172a;
		expected = 128'h d7a0f404fdf5e9f38c65676f322f258b;
		#30;
		// $display("%h", ct);
		if (ct == expected)
			$display("5 PASS");
		else
			$display("5 FAIL %h", ct);
		
		pt = 128'h 6bc0bce12a459991e134741a7f9e1925;
		expected = 128'h 392ef90c3e644b8c09582c2c73df7f80;
		#20;
		// $display("%h", ct);
		if (ct == expected)
			$display("6 PASS");
		else
			$display("6 FAIL %h", ct);
		
		pt = 128'h 000102030405060708090a0b0c0d0e0f;
		expected = 128'h 336e04d28b6ff11d69d0bf4feecfdf56;
		#20;
		// $display("%h", ct);
		if (ct == expected)
			$display("7 PASS");
		else
			$display("7 FAIL %h", ct);
		pt = 128'h 00020406080a0c0e10121416181a1c1f;
		expected = 128'h c49c5a04747f6ed597b7102679e776d5;
		#20;
		// $display("%h", ct);
		if (ct == expected)
			$display("8 PASS");
		else
			$display("8 FAIL %h", ct);
// 		d7a0f404fdf5e9f38c65676f322f258b
// # 392ef90c3e644b8c09582c2c73df7f80
// # 336e04d28b6ff11d69d0bf4feecfdf56
// // # c49c5a04747f6ed597b7102679e776d5
	end
endmodule

// Test 2:
// pt : 6bc0bce12a459991e134741a7f9e1925
// ct : f58c4c04d6e5f1ba779eabfb5f7bfbd6

// Test 3:
// pt : 000102030405060708090a0b0c0d0e0f
// ct : b7bf3a5df43989dd97f0fa97ebce2f4a

// Test 4:
// pt : 00020406080a0c0e10121416181a1c1f
// ct : ee93d380e0f01117fffd78017599514a
