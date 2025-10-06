module lc3_top(
	//Input
	input clk, rst, run,
	input [8:0] Din,
	//Output
	output [8:0] Bus,
	output Done
);
	wire [8:0] IR, R0,R1,R2,R3,R4,R5,R6,R7,G,D,A,as2g, asf2g;
	wire [7:0] enRM, enRR;
	wire [7:0] Xpart, Ypart; 
	wire [2:0] Opcode;
	wire [1:0] Mode;
	wire enIR, enGM, enDM, enAR, enGR, enAddSub, SelAS, endec, selASF, enASF;
	
	//Regiter Block for ir
	Register ir(
		//Input of ir
		.clk(clk),
		.en(enIR),
		.D(Din),
		//Output of ir
		.Q(IR)
	);
	
	//Decoder 3 to 8 controller block
	Decoder3_8 decoder_controll_block(
		//Input of Decoder3_8
		.en(endec),
		.ir(IR),
		//Output of Decoder3_8
		.Xpart(Xpart),
		.Ypart(Ypart),
		.Opcode(Opcode)
	);
	
	//Finite State Machine block
	FSM fsm_block(
		//-------------Input Signal-------------//
		.clk(clk),
		.run(run),
		.rst(rst),
		//-------------DECODER-------------//
		.endec(endec),
		//-------------IR-------------//
		.enir(enIR),
		.Xpart(Xpart),
		.Ypart(Ypart),
		.Opcode(Opcode),
		//-------------MUX-------------//
		.enrM(enRM),
		.enGM(enGM), 
		.enDM(enDM), 
		//-------------REGISTER-------------//
		.enAR(enAR), 
		.enGR(enGR), 
		.enrR(enRR),
		//-------------ADDSUB-------------//
		.enAddSub(enAddSub), 
		.SelAS(SelAS),
		.Mode(Mode),
		//-------------OUT-------------//
		.Done(Done)
	);
	
	//Multiplexer block for choosing data
	Multiplexer multiplexer_block(
		//-------------Input block for r register-------------//
		.r0(enRM[0]),
		.r1(enRM[1]),
		.r2(enRM[2]),
		.r3(enRM[3]),
		.r4(enRM[4]),
		.r5(enRM[5]),
		.r6(enRM[6]),
		.r7(enRM[7]),
		.Gout(enGM),
		.Dout(enDM),
		//-------------REGISTER TO MUX-------------//
		.R0(R0),
		.R1(R1),
		.R2(R2),
		.R3(R3),
		.R4(R4),
		.R5(R5),
		.R6(R6),
		.R7(R7),
		.G(G),
		.Din(Din),
		//-------------Ouptut zone for multiplexer-------------//
		.Bus(Bus)
	);	
	
	//Register Block for r0
	Register r0(
		//Input of r0
		.clk(clk),
		.en(enRR[0]),
		.D(Bus),
		//Output of r0
		.Q(R0)
	);
	
	//Register Block for r1
	Register r1(
		//Input of r1
		.clk(clk),
		.en(enRR[1]),
		.D(Bus),
		//Output of r1
		.Q(R1)
	);
	
	//Register Block for r2
	Register r2(
		//Input of r2
		.clk(clk),
		.en(enRR[2]),
		.D(Bus),
		//Output of r2
		.Q(R2)
	);
	
	//Register Block for r3
	Register r3(
		//Input of r3
		.clk(clk),
		.en(enRR[3]),
		.D(Bus),
		//Output of r3
		.Q(R3)
	);
	
	//Register Block for r4
	Register r4(
		//Input of r4
		.clk(clk),
		.en(enRR[4]),
		.D(Bus),
		//Output of r4
		.Q(R4)
	);
	
	//Register Block for r5
	Register r5(
		//Input of r5
		.clk(clk),
		.en(enRR[5]),
		.D(Bus),
		//Output of r5
		.Q(R5)
	);
	
	//Register Block for r6
	Register r6(
		//Input of r6
		.clk(clk),
		.en(enRR[6]),
		.D(Bus),
		//Output of r6
		.Q(R6)
	);
	
	//Register Block for r7
	Register r7(
		//Input of r7
		.clk(clk),
		.en(enRR[7]),
		.D(Bus),
		//Output of r7
		.Q(R7)
	);
	
	//Register Block for Ar
	Register Ar(
		//Input of Ar
		.clk(clk),
		.en(enAR),
		.D(Bus),
		//Output of Ar
		.Q(A)
	);

	//AddSub Floating Point Number block
	AddSub addSub_FP_block(
		//Input of AddSub
		.A(A),
		.B(Bus),
		.en(enAddSub),
		.Mode(Mode),
		.sel(SelAS),
		//Output of AddSub
		.G(as2g)
	);
	
	//Register Block for Gr
	Register Gr(
		//Input of Gr
		.clk(clk),
		.en(enGR),
		.D(as2g),
		//Output of Gr
		.Q(G)
	);	
endmodule