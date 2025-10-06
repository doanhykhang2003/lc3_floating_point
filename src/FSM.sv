module FSM(
	//Input 
	input run, rst, clk,
	input	 [7:0] Xpart, Ypart, 
	input  [2:0] Opcode,
	//Inout state
	inout  [1:0] State, Nstate,
	//Output
	output [7:0] enrM, enrR,
	output enir, enGM, enDM, enAR, enGR, enAddSub, SelAS, Done, endec, 
	output [1:0] Mode
);
	enum bit [1:0] {S0 = 2'b00, S1 = 2'b01, S2 = 2'b10, S3 = 2'b11} states;
	always @(negedge clk) begin
			//-------------clear all data-------------//
			enrM=8'b00000000;
			enrR=8'b00000000;
			enGM=1'b0;
			enDM=1'b0;
			enAR=1'b0;
			enGR=1'b0;
			enAddSub=1'b0;
			Done=1'b0; enir=1'b0;
			//-------------define state for FSM-------------//
			case(Nstate)
				//-------------this state take data from IR and check-------------//
				S0:begin
						if(!run) 
							State=S0;												
						else begin 
							State=S1; 
							enir=1'b1; 
							endec=1'b1;
						end
					end
				S1:begin
					case(Opcode)
					//-------------this allow data in-------------//
						3'b000: begin
								enrM=Ypart;
								enrR=Xpart;
								Done=1'b1;
							end
						3'b001: begin
								enDM=1'b1;
								enrR=Xpart;
								Done=1'b1;
							end
						3'b010: begin
								enrM=Xpart;
								enAR=1'b1;
							end
						3'b011: begin
								enrM=Xpart;
								enAR=1'b1;
							end
						3'b100: begin
								//increase
								enrM=Xpart;
								enAR=1'b1;
							end
						3'b101: begin
								//decrease
								enrM=Xpart;
								enAR=1'b1;
							end
						3'b110: begin
								//add fraction
								enrM=Xpart;
								enAR=1'b1;
							end
						3'b111: begin
								//sub fraction
								enrM=Xpart;
								enAR=1'b1;
							end
						endcase
					end
				//-------------this state do the next part of the ADD ans SUB part-------------//
				S2:begin
					case(Opcode)
						3'b010: begin
							enrM=Ypart;
							Mode=2'b00;
							SelAS=1'b0;
							enGR=1'b1;
							enAddSub=1'b1;
						end
						3'b011: begin
							enrM=Ypart;
							Mode=2'b00;
							SelAS=1'b1;
							enGR=1'b1;
							enAddSub=1'b1;
						end
						3'b100: begin
							//increase
							Mode=2'b01;
							SelAS=1'b0;
							enGR=1'b1;
							enAddSub=1'b1;
						end
						3'b101: begin
							//decrease
							Mode=2'b01;
							SelAS=1'b1;
							enGR=1'b1;
							enAddSub=1'b1;			
						end
						3'b110: begin
							//add fraction
							enrM=Ypart;
							Mode=2'b10;
							SelAS=1'b0;
							enGR=1'b1;
							enAddSub=1'b1;
						end
						3'b111: begin
							//sub fraction
							enrM=Ypart;
							Mode=2'b10;
							SelAS=1'b1;
							enGR=1'b1;
							enAddSub=1'b1;
						end
					endcase
				end
				//-------------the last part of add and sub-------------//
				S3:begin
					case(Opcode)
						3'b010: begin				
							Done=1'b1;
							enGM=1'b1;
							enrR=Xpart;			
						end
						3'b011: begin
							Done=1'b1;
							enGM=1'b1;
							enrR=Xpart;
						end
						3'b100: begin
							//increase
							Done=1'b1;
							enGM=1'b1;
							enrR=Xpart;
						end
						3'b101: begin
							//decrease
							Done=1'b1;
							enGM=1'b1;
							enrR=Xpart;
						end	  				
						3'b110: begin
							//add fraction
							Done=1'b1;
							enGM=1'b1;
							enrR=Xpart;
						end
						3'b111: begin
							//sub fraction
							Done=1'b1;
							enGM=1'b1;
							enrR=Xpart;
						end
					endcase
				end
			endcase
		if(Done) begin 
			State=2'b00; 
			Nstate=2'b00; 
		end
		else begin 
			Nstate=State; 
			State=State+2'b01; 
		end
	end
endmodule