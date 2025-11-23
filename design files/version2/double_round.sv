/////////////////////////////////////
// Module Name:DoubleRound /////////
// Author: Dvir Bachar///////
// final project - module number _4_//
// Date: 05.12.2024 /////////////////
/////////////////////////////////////

`default_nettype none

module double_round
	(
	input wire [31:0] double_dw_matrix_in [0:3][0:3], // row[0:3], column[3:0]
	output wire [31:0] double_dw_matrix_out [0:3][0:3]
);


wire [31:0] matrix_between_module [0:3][0:3];

column_round column_on_double(
	.colu_dw_matrix_in	(double_dw_matrix_in),
	.colu_dw_matrix_out	(matrix_between_module)
);


row_round row_on_double(
	.row_dw_matrix_in	(matrix_between_module),
	.row_dw_matrix_out	(double_dw_matrix_out)
);

endmodule
