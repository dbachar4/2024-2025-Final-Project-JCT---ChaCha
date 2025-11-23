/////////////////////////////////////
// Module Name:constant_select///////
// Author: Dvir Bachar///////
// final project - module number_6_//
// Date: 05.12.2024 /////////////////
/////////////////////////////////////

`default_nettype none

module constant_select
	(
	input wire 		select_32_or_16,
	output wire [127:0]	constant_bus
	);
///////////////////////////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////////////////////
// select_32_or_16:										                                         //////////
// = 0:constant= "expand 16-byte k" - from key with 128 bit			                     		 //////////
// = 1:constant= "expand 32-byte k" - from key with 256 bit				                     	 //////////
// We will convert the constant text strings into four words according to "small byte order",	 //////////
// a total of four letters per word. ("e"= 0x65)						                         //////////
//												                                                 //////////
//expand 16-byte k:								                                         		 //////////
//		z0=(65,78,70,61), z1=(6E,64,20,31), z2=(36,2D,62,79), z3=(74,65,20,6B)	            	 //////////
//in "LITLE ENDIAN" we get: z0=32'h61707865, z1=32'h3120646E, z2=32'h79622D36, z3=32'h6B206574	 //////////
//											                                                 	 //////////
//expand 32-byte k:										                                         //////////
//		z0=(65,78,70,61), z1=(6E,64,20,33), z2=(32,2D,62,79), z3=(74,65,20,6B)		             //////////
//in "LITLE ENDIAN" we get: z0=32'h61707865, z1=32'h3320646E, z2=32'h79622D32, z3=32'h6B206574	 //////////
///////////////////////////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////////////////////////

reg [31:0]	constant1; 
reg [31:0]	constant2;
reg [31:0]	constant3;
reg [31:0]	constant4;

//------------------------------------------
always @(*) begin
	if (select_32_or_16 == 0) begin //select_32_or_16 = 0     => key is 16bytes length
		constant1 = 32'h61707865;
		constant2 = 32'h3120646E;
		constant3 = 32'h79622D36;
		constant4 = 32'h6B206574;
	end
	else begin //select_32_or_16 = 1     => key is 32bytes length
		constant1 = 32'h61707865;
		constant2 = 32'h3320646E;
		constant3 = 32'h79622D32;
		constant4 = 32'h6B206574;
	end
end
//------------------------------------------

assign constant_bus[127:0] = {constant4[31:0], constant3[31:0], constant2[31:0], constant1[31:0]}; 

//------------------------------------------------------------------

endmodule	//constant_select
