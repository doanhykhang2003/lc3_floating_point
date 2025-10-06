module Register(
	//Input
	input en,clk,
	input [8:0] D,
	//Output
	output [8:0] Q
);
	always_ff @(posedge clk) begin 
		if(en==1'b1) Q=D;
	end
endmodule