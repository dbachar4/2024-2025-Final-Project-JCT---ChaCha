/////////////////////////////////////
// Module Name:RowRound /////////
// Author: Dvir Bachar///////
// final project - module number _2_//
// Date: 05.12.2024 /////////////////
/////////////////////////////////////

`default_nettype none
/// לבדוק אם לשנות את האינדקסים ל 0:3 0:3
module row_round
	(
	input wire [31:0] row_dw_matrix_in [0:3][0:3], // row[0:3], column[3:0]
	output wire [31:0] row_dw_matrix_out [0:3][0:3]
);

wire [31:0] y0;
wire [31:0] y1;
wire [31:0] y2;
wire [31:0] y3;
wire [31:0] y4;
wire [31:0] y5;
wire [31:0] y6;
wire [31:0] y7;
wire [31:0] y8;
wire [31:0] y9;
wire [31:0] y10;
wire [31:0] y11;
wire [31:0] y12;
wire [31:0] y13;
wire [31:0] y14;
wire [31:0] y15;

wire [31:0] z0;
wire [31:0] z1;
wire [31:0] z2;
wire [31:0] z3;
wire [31:0] z4;
wire [31:0] z5;
wire [31:0] z6;
wire [31:0] z7;
wire [31:0] z8;
wire [31:0] z9;
wire [31:0] z10;
wire [31:0] z11;
wire [31:0] z12;
wire [31:0] z13;
wire [31:0] z14;
wire [31:0] z15;


assign y0[31:0] = row_dw_matrix_in[0][0];
assign y1[31:0] = row_dw_matrix_in[0][1];
assign y2[31:0] = row_dw_matrix_in[0][2];
assign y3[31:0] = row_dw_matrix_in[0][3];
assign y4[31:0] = row_dw_matrix_in[1][0];
assign y5[31:0] = row_dw_matrix_in[1][1];
assign y6[31:0] = row_dw_matrix_in[1][2];
assign y7[31:0] = row_dw_matrix_in[1][3];
assign y8[31:0] = row_dw_matrix_in[2][0];
assign y9[31:0] = row_dw_matrix_in[2][1];
assign y10[31:0] = row_dw_matrix_in[2][2];
assign y11[31:0] = row_dw_matrix_in[2][3];
assign y12[31:0] = row_dw_matrix_in[3][0];
assign y13[31:0] = row_dw_matrix_in[3][1];
assign y14[31:0] = row_dw_matrix_in[3][2];
assign y15[31:0] = row_dw_matrix_in[3][3];


assign row_dw_matrix_out[0][0] = z0[31:0]; 
assign row_dw_matrix_out[0][1] = z1[31:0];
assign row_dw_matrix_out[0][2] = z2[31:0];
assign row_dw_matrix_out[0][3] = z3[31:0];
assign row_dw_matrix_out[1][0] = z4[31:0]; 
assign row_dw_matrix_out[1][1] = z5[31:0]; 
assign row_dw_matrix_out[1][2] = z6[31:0];
assign row_dw_matrix_out[1][3] = z7[31:0];
assign row_dw_matrix_out[2][0] = z8[31:0];
assign row_dw_matrix_out[2][1] = z9[31:0];
assign row_dw_matrix_out[2][2] = z10[31:0];
assign row_dw_matrix_out[2][3] = z11[31:0];
assign row_dw_matrix_out[3][0] = z12[31:0];
assign row_dw_matrix_out[3][1] = z13[31:0];
assign row_dw_matrix_out[3][2] = z14[31:0];
assign row_dw_matrix_out[3][3] = z15[31:0];

// 4 instance of quarter_round
//
quarter_round row1(
    .a_in   (y0),
    .b_in   (y5),
    .c_in   (y10),
    .d_in   (y15),
    .a_out  (z0),
    .b_out  (z5),
    .c_out  (z10),
    .d_out  (z15)
);

quarter_round row2(
	.a_in   (y1),
    .b_in   (y6),
    .c_in   (y11),
    .d_in   (y12),
    .a_out  (z1),
    .b_out  (z6),
    .c_out  (z11),
    .d_out  (z12)
);

quarter_round row3(
	.a_in   (y2),
    .b_in   (y7),
    .c_in   (y8),
    .d_in   (y13),
    .a_out  (z2),
    .b_out  (z7),
    .c_out  (z8),
    .d_out  (z13)
);

quarter_round row4(
	.a_in   (y3),
    .b_in   (y4),
    .c_in   (y9),
    .d_in   (y14),
    .a_out  (z3),
    .b_out  (z4),
    .c_out  (z9),
    .d_out  (z14)
);


endmodule
