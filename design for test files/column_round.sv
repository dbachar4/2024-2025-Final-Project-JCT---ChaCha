/////////////////////////////////////
// Module Name:ColumnRound /////////
// Author: Dvir Bachar///////
// final project - module number _3_//
// Date: 05.12.2024 /////////////////
/////////////////////////////////////

`default_nettype none
/// לבדוק אם לשנות את האינדקסים ל 0:3 0:3
module column_round
	(
	input wire [31:0] colu_dw_matrix_in [0:3][0:3], // row[0:3], column[3:0]
	output wire [31:0] colu_dw_matrix_out [0:3][0:3]
);

wire [31:0] x0;
wire [31:0] x1;
wire [31:0] x2;
wire [31:0] x3;
wire [31:0] x4;
wire [31:0] x5;
wire [31:0] x6;
wire [31:0] x7;
wire [31:0] x8;
wire [31:0] x9;
wire [31:0] x10;
wire [31:0] x11;
wire [31:0] x12;
wire [31:0] x13;
wire [31:0] x14;
wire [31:0] x15;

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


assign x0[31:0] = colu_dw_matrix_in[0][0];
assign x1[31:0] = colu_dw_matrix_in[0][1];
assign x2[31:0] = colu_dw_matrix_in[0][2];
assign x3[31:0] = colu_dw_matrix_in[0][3];
assign x4[31:0] = colu_dw_matrix_in[1][0];
assign x5[31:0] = colu_dw_matrix_in[1][1];
assign x6[31:0] = colu_dw_matrix_in[1][2];
assign x7[31:0] = colu_dw_matrix_in[1][3];
assign x8[31:0] = colu_dw_matrix_in[2][0];
assign x9[31:0] = colu_dw_matrix_in[2][1];
assign x10[31:0] = colu_dw_matrix_in[2][2];
assign x11[31:0] = colu_dw_matrix_in[2][3];
assign x12[31:0] = colu_dw_matrix_in[3][0];
assign x13[31:0] = colu_dw_matrix_in[3][1];
assign x14[31:0] = colu_dw_matrix_in[3][2];
assign x15[31:0] = colu_dw_matrix_in[3][3];


assign colu_dw_matrix_out[0][0] = z0[31:0]; 
assign colu_dw_matrix_out[0][1] = z1[31:0];
assign colu_dw_matrix_out[0][2] = z2[31:0];
assign colu_dw_matrix_out[0][3] = z3[31:0];
assign colu_dw_matrix_out[1][0] = z4[31:0]; 
assign colu_dw_matrix_out[1][1] = z5[31:0]; 
assign colu_dw_matrix_out[1][2] = z6[31:0];
assign colu_dw_matrix_out[1][3] = z7[31:0];
assign colu_dw_matrix_out[2][0] = z8[31:0];
assign colu_dw_matrix_out[2][1] = z9[31:0];
assign colu_dw_matrix_out[2][2] = z10[31:0];
assign colu_dw_matrix_out[2][3] = z11[31:0];
assign colu_dw_matrix_out[3][0] = z12[31:0];
assign colu_dw_matrix_out[3][1] = z13[31:0];
assign colu_dw_matrix_out[3][2] = z14[31:0];
assign colu_dw_matrix_out[3][3] = z15[31:0];

// 4 instance of quarter_round
//
quarter_round column1(
    .a_in   (x0),
    .b_in   (x4),
    .c_in   (x8),
    .d_in   (x12),
    .a_out  (z0),
    .b_out  (z4),
    .c_out  (z8),
    .d_out  (z12)
);

quarter_round column2(
	.a_in   (x2),
    .b_in   (x6),
    .c_in   (x10),
    .d_in   (x14),
    .a_out  (z2),
    .b_out  (z6),
    .c_out  (z10),
    .d_out  (z14)
);

quarter_round column3(
    .a_in   (x1),
    .b_in   (x5),
    .c_in   (x9),
    .d_in   (x13),
    .a_out  (z1),
    .b_out  (z5),
    .c_out  (z9),
    .d_out  (z13)
);

quarter_round column4(
    .a_in   (x3),
    .b_in   (x7),
    .c_in   (x11),
    .d_in   (x15),
    .a_out  (z3),
    .b_out  (z7),
    .c_out  (z11),
    .d_out  (z15) 
);


endmodule
