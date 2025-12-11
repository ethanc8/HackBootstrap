/**
 * The Hack CPU (Central Processing unit), consisting of an ALU,
 * two registers named A and D, and a program counter named PC.
 * The CPU is designed to fetch and execute instructions written in 
 * the Hack machine language. In particular, functions as follows:
 * Executes the inputted instruction according to the Hack machine 
 * language specification. The D and A in the language specification
 * refer to CPU-resident registers, while M refers to the external
 * memory location addressed by A, i.e. to Memory[A]. The inM input 
 * holds the value of this location. If the current instruction needs 
 * to write a value to M, the value is placed in outM, the address 
 * of the target location is placed in the addressM output, and the 
 * writeM control bit is asserted. (When writeM==0, any value may 
 * appear in outM). The outM and writeM outputs are combinational: 
 * they are affected instantaneously by the execution of the current 
 * instruction. The addressM and pc outputs are clocked: although they 
 * are affected by the execution of the current instruction, they commit 
 * to their new values only in the next time step. If reset==1 then the 
 * CPU jumps to address 0 (i.e. pc is set to 0 in next time step) rather 
 * than to the address resulting from executing the current instruction. 
 */

`default_nettype none
module CPU(
		input clk,
    	input [15:0] inM,         	// M value input  (M = contents of RAM[A])
    	input [15:0] instruction, 	// Instruction for execution
		input reset,				// Signals whether to re-start the current
                         			// program (reset==1) or continue executing
                         			// the current program (reset==0).

    	output [15:0] outM,			// M value output
    	output writeM,				// Write to M? 
    	output [15:0] addressM,		// Address in data memory (of M) to read
    	output [15:0] pc			// address of next instruction
);

	wire isC, isA, alu_no, alu_f, alu_ny, alu_zy, alu_nx, alu_zx, aluInputFromM, JGT, JEQ, JLT, destM, destA, destD, loadA, positive, shouldJGT, shouldJEQ, shouldJLT, shouldJump;

	// **Attention:** In the original specification of HACK all C instruction have the binary form: 111xxxxxxxxxxxxx and A instruction have the form 0xxxxxxxxxxxxxxx. In order to use HACK with instruction memory ROM >32K (to play tetris), we will also interpret the machine language instructions starting with 000-110 as A-instructions, allowing the following jumps for all labels up to 56K!
	// ```
	// @label
	// 0;JMP
	// ```

	// Originally this was instruction[15]
	assign isC = instruction[15] & instruction[14] & instruction[13];
	assign isA = !isC;

	assign alu_no = instruction[6];
	assign alu_f = instruction[7];
	assign alu_ny = instruction[8];
	assign alu_zy = instruction[9];
	assign alu_nx = instruction[10];
	assign alu_zx = instruction[11];

	assign aluInputFromM = instruction[12];

	// We don't want to do anything if it's an A-instruction
	assign JGT = instruction[0] & isC;
	assign JEQ = instruction[1] & isC;
	assign JLT = instruction[2] & isC;

	assign destM = instruction[3] & isC;
	assign destD = instruction[4] & isC;
	assign destA = instruction[5] & isC;

	assign writeM = destM;

	// Fill the A-register
	// If this is an A-instruction, load the A-register with the instruction word
	// Otherwise, if the output of the ALU is supposed to go into the A-register, do so
	wire [15:0] aIn;
	wire [15:0] aOut;
	assign loadA = isA | destA;
	assign aIn = isC ? aluOut : instruction;
	Register ARegister(.in(aIn), .out(aOut), .load(loadA), .clk(clk));
	assign addressM = aOut;

	// Fill the D-register
	// We only do this when the destination of the ALU output is D
	wire [15:0] dOut;
	Register DRegister(.in(aluOut), .out(dOut), .load(destD), .clk(clk));

	// Compute with ALU
	wire [15:0] aluOut;
	wire [15:0] y;
	wire zr, ng;
	assign y = aluInputFromM ? inM : aOut;
	ALU alu(.x(dOut), .y(y), .zx(alu_zx), .nx(alu_nx), .zy(alu_zy), .ny(alu_ny), .f(alu_f), .no(alu_no), .out(aluOut), .zr(zr), .ng(ng));
	assign outM = aluOut;

	// Determine if we should jump
	assign positive = !ng & !zr;
	assign shouldJGT = positive & JGT;
	assign shouldJEQ = zr & JEQ;
	assign shouldJLT = ng & JLT;
	assign shouldJump = shouldJGT | shouldJEQ | shouldJLT;

	// Deal with program counter
	PC progcounter(.in(aOut), .load(shouldJump), .inc(1'b1), .reset(reset), .out(pc), .clk(clk));

endmodule
