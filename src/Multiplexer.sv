module Multiplexer(
	//Input
	input [8:0] R0, R1, R2, R3, R4, R5, R6, R7, G, Din,
	input [0:0] r0, r1, r2, r3, r4, r5, r6, r7, Gout, Dout,
	//Output
	output [8:0] Bus
);
	wire [9:0] I;
	always_comb begin
		I={Dout,Gout,r7,r6,r5,r4,r3,r2,r1,r0};
		case (I)
			10'b0000000001: Bus=R0;
			10'b0000000010: Bus=R1;
			10'b0000000100: Bus=R2;
			10'b0000001000: Bus=R3;
			10'b0000010000: Bus=R4;
			10'b0000100000: Bus=R5;
			10'b0001000000: Bus=R6;
			10'b0010000000: Bus=R7;
			10'b0100000000: Bus=G;
			10'b1000000000: Bus=Din;
			default 
				Bus=9'b000000000;
		endcase	
	end

endmodule