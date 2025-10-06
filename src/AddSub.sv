module AddSub(
	//Input
	input [8:0] A,B,
	input [1:0] Mode,
	input en, sel,
	//Output
	output [8:0] G
);
	wire sA, sB, sG;
	wire [1:0] test;
	wire [2:0] eA, eB, eG;
	wire [3:0] fG;
	wire [4:0] fA, fB;
	wire [5:0] ans;
	always @(*) begin					
			case(Mode)
				//-------------add sub normal-------------//
				2'b00: begin 
						G = A + (sel?(-B):(+B));
				end
				//-------------add sub 1-------------//
				2'b01: begin 
						G = A + (sel?(-9'b00000001):(+9'b00000001));
				end
				//-------------add sub fraction-------------//
				2'b10: begin 
					sA=A[7];   
					sB=B[7];
					eA=A[6:4]; 
					eB=B[6:4];
					fB = {1'b1,B[3:0]}; 
					fA = {1'b1,A[3:0]};	
					if(eA > eB) begin 
						fB = fB >> (eA-eB); 
						sG = sA; 
						eG = eA; 
					end
					if(eA<eB ) begin 
						fA = fA >> (eB-eA); 
						sG = sB; 
						eG = eB; 
					end
					else begin 
						if(fA>=fB) begin 
							sG = sA; 
							eG = eA; 
						end
						if(fB> fA) begin 
							sG = sB; 
							eG = eB; 
						end
					end					
					ans = (sel ? ((sA? (-fA):(fA)) - (sB? (-fB): (fB))) : ((sA? (-fA):(fA)) + (sB? (-fB): (fB))));		
					test=ans[5:4];
					//-------------normalizing-------------//
					case(test)
						0 : begin  
							while ((test[0]==0)&& (ans != 0) ) begin 
								ans = ans<<1; 
								eG = eG - 3'b001; 
							end
							fG=ans[3:0];
						end						
						1 : 
							fG=ans[3:0]; 
						2 : begin  
							ans = ans>>1; 
							fG=ans[3:0]; 
							eG = eG + 3'b001; 
						end
						3 : begin  
							ans = ans>>1; 
							fG=ans[3:0]; 
							eG = eG + 3'b001; 
						end
					endcase
					//-------------Done Output-------------//
					G={1'b0, sG, eG, fG};
				end
		endcase
	end
endmodule