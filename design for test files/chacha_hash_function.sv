/////////////////////////////////////
// Module Name:ChaCha_hash_function//
// Author: Dvir Bachar 			/////
// final project - module number_5 //
// Date: 05.12.2024 /////////////////
/////////////////////////////////////


//CODE FOR TEST!!
// instead get "chacha_dw_matrix_in" as input I force it to be an specipic matrix

`default_nettype none

module chacha_hash_function
	(
	//input wire [31:0] chacha_dw_matrix_in [0:3][0:3], 
	input wire [1:0] sel_chacha_mod,
    output reg [31:0] chacha_dw_matrix_out [0:3][0:3]
);

//inside signals:
wire [31:0] matrix_out1_in2 [0:3][0:3];
wire [31:0] matrix_out2_in3 [0:3][0:3];
wire [31:0] matrix_out3_in4 [0:3][0:3];
wire [31:0] matrix_out4_in5 [0:3][0:3];
wire [31:0] matrix_out5_in6 [0:3][0:3];
wire [31:0] matrix_out6_in7 [0:3][0:3];
wire [31:0] matrix_out7_in8 [0:3][0:3];
wire [31:0] matrix_out8_in9 [0:3][0:3];
wire [31:0] matrix_out9_in10 [0:3][0:3];
wire [31:0] matrix_out10 [0:3][0:3];

reg [31:0] matrix_selected_by_mod [0:3][0:3];

/////////////////////////////////////////////////////////////////
/////////////////////////////////////////////////////////////////
// for test
//set zeros to chacha_dw_matrix_in instead of get it as input:
wire [31:0] chacha_dw_matrix_in [0:3][0:3];
assign chacha_dw_matrix_in[0][0] = 32'h61707865;
assign chacha_dw_matrix_in[0][1] = 32'h3320646e;
assign chacha_dw_matrix_in[0][2] = 32'h79622d32;
assign chacha_dw_matrix_in[0][3] = 32'h6b206574;
assign chacha_dw_matrix_in[1][0] = 32'h03020100;
assign chacha_dw_matrix_in[1][1] = 32'h07060504;
assign chacha_dw_matrix_in[1][2] = 32'h0b0a0908;
assign chacha_dw_matrix_in[1][3] = 32'h0f0e0d0c;
assign chacha_dw_matrix_in[2][0] = 32'h13121110;
assign chacha_dw_matrix_in[2][1] = 32'h17161514;
assign chacha_dw_matrix_in[2][2] = 32'h1b1a1918;
assign chacha_dw_matrix_in[2][3] = 32'h1f1e1d1c;
assign chacha_dw_matrix_in[3][0] = 32'h00000001;
assign chacha_dw_matrix_in[3][1] = 32'h09000000;
assign chacha_dw_matrix_in[3][2] = 32'h4a000000;
assign chacha_dw_matrix_in[3][3] = 32'h00000000;

//defin the matrix that we expect to see in the chacha_dw_matrix_out, by wikipedia, for easyer check:
wire [31:0] expect_matrix_out [0:3][0:3];
assign expect_matrix_out[0][0] = 32'he4e7f110;
assign expect_matrix_out[0][1] = 32'h15593bd1;
assign expect_matrix_out[0][2] = 32'h1fdd0f50;
assign expect_matrix_out[0][3] = 32'hc47120a3;
assign expect_matrix_out[1][0] = 32'hc7f4d1c7;
assign expect_matrix_out[1][1] = 32'h0368c033;
assign expect_matrix_out[1][2] = 32'h9aaa2204;
assign expect_matrix_out[1][3] = 32'h4e6cd4c3;
assign expect_matrix_out[2][0] = 32'h466482d2;
assign expect_matrix_out[2][1] = 32'h09aa9f07;
assign expect_matrix_out[2][2] = 32'h05d7c214;
assign expect_matrix_out[2][3] = 32'ha2028bd9;
assign expect_matrix_out[3][0] = 32'hd19c12b5;
assign expect_matrix_out[3][1] = 32'hb94e16de;
assign expect_matrix_out[3][2] = 32'he883d0cb;
assign expect_matrix_out[3][3] = 32'h4e3c50a2;

///////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////


always @(*) begin
    case (sel_chacha_mod)
        2'b00: matrix_selected_by_mod = matrix_out10;     // double round x 10 = chacha20
        2'b01: matrix_selected_by_mod = matrix_out4_in5;  // double round x 4 = chacha8
        2'b10: matrix_selected_by_mod = matrix_out6_in7;  // double round x 6 = chacha12
        default: matrix_selected_by_mod = matrix_out10;   // double round x 10 = chacha20
    endcase
end


	
integer i, j;

// implement "chacha_dw_matrix_out = chacha_dw_matrix_in + matrix_selected_by_mod;" by elelment.
always @(*) begin
	for (i=0; i<4; i=i+1) begin
		for(j=0; j<4; j=j+1) begin
			chacha_dw_matrix_out[i][j] = chacha_dw_matrix_in[i][j] + matrix_selected_by_mod[i][j];
		end
	end
end



double_round u_double_round_1(
	.double_dw_matrix_in	(chacha_dw_matrix_in),
	.double_dw_matrix_out	(matrix_out1_in2)
);

double_round u_double_round_2(
	.double_dw_matrix_in	(matrix_out1_in2),
	.double_dw_matrix_out	(matrix_out2_in3)
);

double_round u_double_round_3(
	.double_dw_matrix_in	(matrix_out2_in3),
	.double_dw_matrix_out	(matrix_out3_in4)
);

double_round u_double_round_4(
	.double_dw_matrix_in	(matrix_out3_in4),
	.double_dw_matrix_out	(matrix_out4_in5)
);

double_round u_double_round_5(
	.double_dw_matrix_in	(matrix_out4_in5),
	.double_dw_matrix_out	(matrix_out5_in6)
);

double_round u_double_round_6(
	.double_dw_matrix_in	(matrix_out5_in6),
	.double_dw_matrix_out	(matrix_out6_in7)
);

double_round u_double_round_7(
	.double_dw_matrix_in	(matrix_out6_in7),
	.double_dw_matrix_out	(matrix_out7_in8)
);

double_round u_double_round_8(
	.double_dw_matrix_in	(matrix_out7_in8),
	.double_dw_matrix_out	(matrix_out8_in9)
);

double_round u_double_round_9(
	.double_dw_matrix_in	(matrix_out8_in9),
	.double_dw_matrix_out	(matrix_out9_in10)
);

double_round u_double_round_10(
	.double_dw_matrix_in	(matrix_out9_in10),
	.double_dw_matrix_out	(matrix_out10)
);

endmodule