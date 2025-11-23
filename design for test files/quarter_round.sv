/////////////////////////////////////
// Module Name:QuarterRound /////////
// Author: Dvir Bachar///////
// final project - module number _1_//
// Date: 05.12.2024 /////////////////
/////////////////////////////////////

`default_nettype none

module quarter_round #(
// parameters default for chacha:
	ROTATE1 = 16,
	ROTATE2 = 12,
	ROTATE3 = 8,
	ROTATE4 = 7)
	(
// inputs - the function get 4 words:
	input wire [31:0] a_in,
	input wire [31:0] b_in,
	input wire [31:0] c_in,
	input wire [31:0] d_in,
// outputs - the function get out 4 words:
	output wire [31:0] a_out,
	output wire [31:0] b_out,
	output wire [31:0] c_out,
	output wire [31:0] d_out
);
//////////////////////////////////////////////////////////////// 
////////////////////////////////////////////////////////////////
// We will use internal signals to do all the required actions 
// to making sure the whole process works correctly. 

wire [31:0] temp_a, temp_b, temp_c, temp_d;
wire [31:0] temp_d_rotated, temp_b_rotated;
wire [31:0] temp_a_2, temp_b_2, temp_c_2, temp_d_2;
wire [31:0] temp_d_2_rotated, temp_b_2_rotated;


// a=a+b, d=d^a, d=d<<<16
assign temp_a = a_in + b_in;
assign temp_d = d_in ^ temp_a;
assign temp_d_rotated = (temp_d << ROTATE1) | (temp_d >> (32 - ROTATE1));

// c=c+d, b=b^c, b=b<<<12
assign temp_c = c_in + temp_d_rotated;
assign temp_b = b_in ^ temp_c;
assign temp_b_rotated = (temp_b << ROTATE2) | (temp_b >> (32 - ROTATE2));

// a=a+b, d=d^a, d=d<<<8
assign temp_a_2 = temp_a + temp_b_rotated;
assign temp_d_2 = temp_d_rotated ^ temp_a_2;
assign temp_d_2_rotated = (temp_d_2 << ROTATE3) | (temp_d_2 >> (32 - ROTATE3));

// c=c+d, b=b^c, b=b<<<7
assign temp_c_2 = temp_c + temp_d_2_rotated;
assign temp_b_2 = temp_b_rotated ^ temp_c_2;
assign temp_b_2_rotated = (temp_b_2 << ROTATE4) | (temp_b_2 >> (32 - ROTATE4));


assign a_out = temp_a_2;
assign b_out = temp_b_2_rotated;
assign c_out = temp_c_2;
assign d_out = temp_d_2_rotated;

endmodule