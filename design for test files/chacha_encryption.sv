/////////////////////////////////////
// Module Name:chacha_encryption//////
// Author: Dvir Bachar///////
// final project - module number_8_//
// Date: 05.12.2024 /////////////////
/////////////////////////////////////

`default_nettype none

module chacha_encryption
	(
	input wire 		clk, //???????
	input wire 		rst_n,//???????
	
	input wire [1:0]	chacha_mod_encryption,	// default or 00 for chacha20, 01 for chacha8, 10 for chacha12
	input wire [255:0] 	key_256_in,
	//input wire [127:0]  key_128_in,
	input wire 			key_select, //for constant_select
	input wire [511:0]	plain_text_i,	
	input wire [63:0]	two_nonce_words,
    input wire [63:0]	counter_index,
	output wire [511:0] cipher_text_i
);

reg [255:0] key_final_in;
wire [31:0] key_0; //key_0
wire [31:0] key_1; //key_0
wire [31:0] key_2; //key_0
wire [31:0] key_3; //key_0
wire [31:0] key_4; //key_1
wire [31:0] key_5; //key_1
wire [31:0] key_6; //key_1
wire [31:0] key_7; //key_1


wire [31:0] count_0;
wire [31:0] count_1;


wire [31:0] nonce_0;
wire [31:0] nonce_1;

wire [127:0] four_constant_dw;   // get from consatant_select module.
wire [31:0] constant_0;
wire [31:0] constant_1;
wire [31:0] constant_2;
wire [31:0] constant_3;

wire [31:0] encryption_matrix_in[0:3][0:3]; //for the hash function
wire [31:0] hash_matrix_out[0:3][0:3];

wire [31:0] plain_text_0;
wire [31:0] plain_text_1;
wire [31:0] plain_text_2;
wire [31:0] plain_text_3;
wire [31:0] plain_text_4;
wire [31:0] plain_text_5;
wire [31:0] plain_text_6;
wire [31:0] plain_text_7;
wire [31:0] plain_text_8;
wire [31:0] plain_text_9;
wire [31:0] plain_text_10;
wire [31:0] plain_text_11;
wire [31:0] plain_text_12;
wire [31:0] plain_text_13;
wire [31:0] plain_text_14;
wire [31:0] plain_text_15;

//להוסיף אולי עוד מטריצה של מידע מוצפן
wire [31:0] cipher_text_0;
wire [31:0] cipher_text_1;
wire [31:0] cipher_text_2;
wire [31:0] cipher_text_3;
wire [31:0] cipher_text_4;
wire [31:0] cipher_text_5;
wire [31:0] cipher_text_6;
wire [31:0] cipher_text_7;
wire [31:0] cipher_text_8;
wire [31:0] cipher_text_9;
wire [31:0] cipher_text_10;
wire [31:0] cipher_text_11;
wire [31:0] cipher_text_12;
wire [31:0] cipher_text_13;
wire [31:0] cipher_text_14;
wire [31:0] cipher_text_15;

//-----------------------------------------------------------------
//--------------- the final key to encryption matrix -------------//
/*always @(*) begin
	case (key_select)
		1'b1: begin
			key_final_in[255:0] = key_256_in[255:0];
		end
		1'b0: begin
			key_final_in[255:0] = {key_128_in[127:0],key_128_in[127:0]};
		end
	endcase
end

assign key_0[31:0] = key_final_in[31:0];
assign key_1[31:0] = key_final_in[63:32];
assign key_2[31:0] = key_final_in[95:64];
assign key_3[31:0] = key_final_in[127:96];
assign key_4[31:0] = key_final_in[159:128];
assign key_5[31:0] = key_final_in[191:160];
assign key_6[31:0] = key_final_in[223:192];
assign key_7[31:0] = key_final_in[255:224];*/

assign key_0[31:0] = key_256_in[31:0];
assign key_1[31:0] = key_256_in[63:32];
assign key_2[31:0] = key_256_in[95:64];
assign key_3[31:0] = key_256_in[127:96];
assign key_4[31:0] = key_256_in[159:128];
assign key_5[31:0] = key_256_in[191:160];
assign key_6[31:0] = key_256_in[223:192];
assign key_7[31:0] = key_256_in[255:224];

//------------------------------------------------------------------
//--------------------- block counter ----------------------------//

assign count_0[31:0] = counter_index[31:0];
assign count_1[31:0] = counter_index[63:32];

//--------------------------------------------------------------------
//---------------------- nonce words -------------------------------//

assign nonce_0[31:0] = two_nonce_words[31:0];
assign nonce_1[31:0] = two_nonce_words[63:32];

//--------------------------------------------------------------------
//--------------------- constant words -----------------------------//

assign constant_0[31:0]= four_constant_dw[31:0]; 
assign constant_1[31:0]= four_constant_dw[63:32];
assign constant_2[31:0]= four_constant_dw[95:64];
assign constant_3[31:0]= four_constant_dw[127:96];

//--------------------------------------------------------------------
//--------------------- encryption matrix --------------------------//

assign encryption_matrix_in[0][0] = constant_0[31:0];
assign encryption_matrix_in[0][1] = constant_1[31:0];
assign encryption_matrix_in[0][2] = constant_2[31:0];
assign encryption_matrix_in[0][3] = constant_3[31:0];
assign encryption_matrix_in[1][0] = key_0[31:0]; 
assign encryption_matrix_in[1][1] = key_1[31:0];
assign encryption_matrix_in[1][2] = key_2[31:0];
assign encryption_matrix_in[1][3] = key_3[31:0];
assign encryption_matrix_in[2][0] = key_4[31:0];
assign encryption_matrix_in[2][1] = key_5[31:0];
assign encryption_matrix_in[2][2] = key_6[31:0];
assign encryption_matrix_in[2][3] = key_7[31:0];
assign encryption_matrix_in[3][0] = nonce_0[31:0];
assign encryption_matrix_in[3][1] = nonce_1[31:0];
assign encryption_matrix_in[3][2] = count_0[31:0];
assign encryption_matrix_in[3][3] = count_1[31:0];

//--------------------------------------------------------------------
//--------------------- plain text devide ---------------------------//

assign plain_text_0[31:0] = plain_text_i[31:0];
assign plain_text_1[31:0] = plain_text_i[63:32];
assign plain_text_2[31:0] = plain_text_i[95:64];
assign plain_text_3[31:0] = plain_text_i[127:96];
assign plain_text_4[31:0] = plain_text_i[159:128];
assign plain_text_5[31:0] = plain_text_i[191:160];
assign plain_text_6[31:0] = plain_text_i[223:192];
assign plain_text_7[31:0] = plain_text_i[255:224];
assign plain_text_8[31:0] = plain_text_i[287:256];
assign plain_text_9[31:0] = plain_text_i[319:288];
assign plain_text_10[31:0] = plain_text_i[351:320];
assign plain_text_11[31:0] = plain_text_i[383:352];
assign plain_text_12[31:0] = plain_text_i[415:384];
assign plain_text_13[31:0] = plain_text_i[447:416];
assign plain_text_14[31:0] = plain_text_i[479:448];
assign plain_text_15[31:0] = plain_text_i[511:480];

//--------------------------------------------------------------------
//--------------------- cipher text out ---------------------------//

assign cipher_text_0[31:0] = plain_text_0[31:0] ^ hash_matrix_out[0][0];
assign cipher_text_1[31:0] = plain_text_1[31:0] ^ hash_matrix_out[0][1];
assign cipher_text_2[31:0] = plain_text_2[31:0] ^ hash_matrix_out[0][2];
assign cipher_text_3[31:0] = plain_text_3[31:0] ^ hash_matrix_out[0][3];
assign cipher_text_4[31:0] = plain_text_4[31:0] ^ hash_matrix_out[1][0];
assign cipher_text_5[31:0] = plain_text_5[31:0] ^ hash_matrix_out[1][1];
assign cipher_text_6[31:0] = plain_text_6[31:0] ^ hash_matrix_out[1][2];
assign cipher_text_7[31:0] = plain_text_7[31:0] ^ hash_matrix_out[1][3];
assign cipher_text_8[31:0] = plain_text_8[31:0] ^ hash_matrix_out[2][0];
assign cipher_text_9[31:0] = plain_text_9[31:0] ^ hash_matrix_out[2][1];
assign cipher_text_10[31:0] = plain_text_10[31:0] ^ hash_matrix_out[2][2];
assign cipher_text_11[31:0] = plain_text_11[31:0] ^ hash_matrix_out[2][3];
assign cipher_text_12[31:0] = plain_text_12[31:0] ^ hash_matrix_out[3][0];
assign cipher_text_13[31:0] = plain_text_13[31:0] ^ hash_matrix_out[3][1];
assign cipher_text_14[31:0] = plain_text_14[31:0] ^ hash_matrix_out[3][2];
assign cipher_text_15[31:0] = plain_text_15[31:0] ^ hash_matrix_out[3][3];

assign cipher_text_i[511:0] = {cipher_text_15[31:0],cipher_text_14[31:0],cipher_text_13[31:0],cipher_text_12[31:0],
				cipher_text_11[31:0],cipher_text_10[31:0],cipher_text_9[31:0],cipher_text_8[31:0],
				cipher_text_7[31:0],cipher_text_6[31:0],cipher_text_5[31:0],cipher_text_4[31:0],
				cipher_text_3[31:0],cipher_text_2[31:0],cipher_text_1[31:0],cipher_text_0[31:0]};

//--------------------------------------------------------------------
//--------------------- insatancition --------------------------------//
//------- constatnt select instance
constant_select u_constant_select(
	.select_32_or_16 	(key_select),
	.constant_bus		(four_constant_dw)
);

//------- chacha hase function instance
chacha_hash_function u_chacha_hash_function(
	.chacha_dw_matrix_in	(encryption_matrix_in),
	.sel_chacha_mod		(chacha_mod_encryption),
	.chacha_dw_matrix_out	(hash_matrix_out)
);

//-----------------------------------------------------------------

endmodule
