module Decoder3_8(
	//Input
	input [8:0] ir,
	input en,
	//Output
	output [7:0] Xpart, Ypart, 
	output [2:0] Opcode
);
	wire [2:0] Xp, Yp;
	assign Opcode=ir[8:6];
	assign Xp=ir[5:3];
	assign Yp=ir[2:0];
	always @(*)begin
		case (Xp)
			3'b000: Xpart=8'b00000001;
			3'b001: Xpart=8'b00000010;
			3'b010: Xpart=8'b00000100;
			3'b011: Xpart=8'b00001000;
			3'b100: Xpart=8'b00010000;
			3'b101: Xpart=8'b00100000;
			3'b110: Xpart=8'b01000000;
			3'b111: Xpart=8'b10000000;
			default Xpart=8'b00000000;
		endcase
		
		case (Yp)
		   3'b000: Ypart=8'b00000001;
			3'b001: Ypart=8'b00000010;
			3'b010: Ypart=8'b00000100;
			3'b011: Ypart=8'b00001000;
			3'b100: Ypart=8'b00010000;
			3'b101: Ypart=8'b00100000;
			3'b110: Ypart=8'b01000000;
			3'b111: Ypart=8'b10000000;
			default Ypart=8'b00000000;
		endcase
	end
endmodule