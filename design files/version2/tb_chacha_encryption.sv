/////////////////////////////////////
// Module Name: tb_chacha_encryption/
// Author: Dvir Bachar            ///
// final project				 ////
// Date: 29.04.2025 /////////////////
/////////////////////////////////////

`default_nettype none
`timescale 1 ns / 1 ps

module tb_chacha_encryption ();

integer     data_file_in;
integer     statusD;

reg     	TB_clk  = 0;
//reg			TB_reset;
//wire		TB_ready;

reg [1:0]	tb_chacha_mod_encryption;	//00 or default for chacha20
reg [255:0] tb_key_256_in;   //1st value in the test_vector
reg			tb_key_select;				// 1 or default for 32bytes length
reg	[511:0]	tb_plain_text_i; //2nd value in the test_vector
reg	[95:0]	tb_nonce_words;  //3rd value in the test_vector
reg	[31:0]	tb_counter_index;//4th value in the test_vector
reg	[511:0] tb_cipher_text_i;//5th value in the test_vector

wire [511:0] tb_data_out;

always
  #5 TB_clk = ~ TB_clk;


/*initial 
	begin
		TB_reset = 1;
		#56	TB_reset = 0;
	end*/

initial 
  data_file_in = $fopen("test_vectors.txt", "r");

/*
always @ (posedge TB_clk)
	if ( ! $feof(data_file_in))
		begin
			statusD = $fscanf(data_file_in,"%h %h %h %h %h\n" , tb_key_256_in, tb_plain_text_i, tb_nonce_words, tb_counter_index, tb_cipher_text_i);
		end
*/


//-------------load the values for all signals-----------------

//the signals that dosnt exsist in test_vector file:
initial begin
    tb_chacha_mod_encryption = 2'b00; // לבחור ChaCha20
    tb_key_select = 1'b1;             // לבחור key בגודל 32 bytes
end
/*
//load the values from test_vector file:
always @ (posedge TB_clk)//בהנחה שכל סבב הצפנה לוקח פחות ממחזור שעון אחד, אחרת צריך לתלות את זה בסיגנל 'איז רדי' או משהו בסגנון שיגיע מתוך המודול שתחת בדיקה ולא בעליית השעון
	if (tb_data_out == tb_cipher_text_i)
		$display("time = %8t | P = %128h     | C = %128h       | Result = %128h | PASS", 
				 $time,  	  tb_plain_text_i, tb_cipher_text_i, tb_data_out);
	else
		$display("time = %8t | P = %128h     | C = %128h       | Result = %128h | FAIL", 
				 $time,	      tb_plain_text_i, tb_cipher_text_i, tb_data_out);
//-------------------------------------------------------------
*/
initial 
begin
  repeat (20) @ (posedge TB_clk);
  while ( ! $feof(data_file_in)) 
  begin
    @ (negedge TB_clk);
    statusD = $fscanf(data_file_in,"%h %h %h %h %h\n" , tb_key_256_in, tb_plain_text_i, tb_nonce_words, tb_counter_index, tb_cipher_text_i);
    repeat (20) @ (posedge TB_clk);
	if (tb_data_out == tb_cipher_text_i)
		$display("time = %8t | P = %128h     | C = %128h       | Result = %128h | PASS", 
				 $time,  	  tb_plain_text_i, tb_cipher_text_i, tb_data_out);
	else
		$display("time = %8t | P = %128h     | C = %128h       | Result = %128h | FAIL", 
				 $time,	      tb_plain_text_i, tb_cipher_text_i, tb_data_out);
  end
end

chacha_encryption DUT
(
.chacha_mod_encryption  (tb_chacha_mod_encryption),
.key_256_in  			(tb_key_256_in ),
.key_select  			(tb_key_select  ),
.plain_text_i 			(tb_plain_text_i),
.nonce_words			(tb_nonce_words),
.counter_index			(tb_counter_index),
.cipher_text_i			(tb_data_out) //cipher_text_i is the practical output while tb_cipher_text_i is the expected output.
);

endmodule