/////////////////////////////////////
// Module Name:ChaCha_hash_function//
// Author: Dvir Bachar 			/////
// final project - module number_5 //
// Date: 05.12.2024 /////////////////
/////////////////////////////////////


// instead get "chacha_dw_matrix_in" as input I force it to be an specipic matrix

`default_nettype none

module chacha_hash_function
	(
	input wire [31:0] chacha_dw_matrix_in [0:3][0:3], 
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