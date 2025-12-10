/**
 * The complete address space of the Hack computer's memory,
 * including RAM and memory-mapped I/O. 
 * The chip facilitates read and write operations, as follows:
 *     Read:  out(t) = Memory[address(t)](t)
 *     Write: if load(t-1) then Memory[address(t-1)](t) = in(t-1)
 * In words: the chip always outputs the value stored at the memory 
 * location specified by address. If load==1, the in value is loaded 
 * into the memory location specified by address. This value becomes 
 * available through the out output from the next time step onward.
 * Address space rules:
 * RAM 0x0000 - 0x0EFF (3840 words)
 * IO  0x1000 - 0x100F (maps to 16 different devices)
 * The behavior of IO addresses is described in 06_IO-Devices
 */

`default_nettype none
module Memory(
	input [15:0] address,
	input load,
	output [15:0] out,
	output loadRAM,
	output loadIO0,
	output loadIO1,
	output loadIO2,
	output loadIO3,
	output loadIO4,
	output loadIO5,
	output loadIO6,
	output loadIO7,
	output loadIO8,
	output loadIO9,
	output loadIOA,
	output loadIOB,
	output loadIOC,
	output loadIOD,
	output loadIOE,
	output loadIOF,
	input [15:0] inRAM,
	input [15:0] inIO0,
	input [15:0] inIO1,
	input [15:0] inIO2,
	input [15:0] inIO3,
	input [15:0] inIO4,
	input [15:0] inIO5,
	input [15:0] inIO6,
	input [15:0] inIO7,
	input [15:0] inIO8,
	input [15:0] inIO9,
	input [15:0] inIOA,
	input [15:0] inIOB,
	input [15:0] inIOC,
	input [15:0] inIOD,
	input [15:0] inIOE,
	input [15:0] inIOF
);

	// Address decoding
	// RAM: 0x0000 - 0x0EFF (i.e. address < 0x0F00)
	wire isRAM = (address < 16'h0F00);

	// IO: 0x1000 - 0x100F (16 devices)
	wire isIO  = (address[15:4] == 12'h100);
	wire [3:0] io_sel = address[3:0];

	// Load signals
	assign loadRAM = load & isRAM;

	assign loadIO0 = load & isIO & (io_sel == 4'h0);
	assign loadIO1 = load & isIO & (io_sel == 4'h1);
	assign loadIO2 = load & isIO & (io_sel == 4'h2);
	assign loadIO3 = load & isIO & (io_sel == 4'h3);
	assign loadIO4 = load & isIO & (io_sel == 4'h4);
	assign loadIO5 = load & isIO & (io_sel == 4'h5);
	assign loadIO6 = load & isIO & (io_sel == 4'h6);
	assign loadIO7 = load & isIO & (io_sel == 4'h7);
	assign loadIO8 = load & isIO & (io_sel == 4'h8);
	assign loadIO9 = load & isIO & (io_sel == 4'h9);
	assign loadIOA = load & isIO & (io_sel == 4'hA);
	assign loadIOB = load & isIO & (io_sel == 4'hB);
	assign loadIOC = load & isIO & (io_sel == 4'hC);
	assign loadIOD = load & isIO & (io_sel == 4'hD);
	assign loadIOE = load & isIO & (io_sel == 4'hE);
	assign loadIOF = load & isIO & (io_sel == 4'hF);

	// Read mux
	reg [15:0] out_reg;
	always @(*) begin
		if (isRAM) begin
			out_reg = inRAM;
		end else if (isIO) begin
			case (io_sel)
				4'h0: out_reg = inIO0;
				4'h1: out_reg = inIO1;
				4'h2: out_reg = inIO2;
				4'h3: out_reg = inIO3;
				4'h4: out_reg = inIO4;
				4'h5: out_reg = inIO5;
				4'h6: out_reg = inIO6;
				4'h7: out_reg = inIO7;
				4'h8: out_reg = inIO8;
				4'h9: out_reg = inIO9;
				4'hA: out_reg = inIOA;
				4'hB: out_reg = inIOB;
				4'hC: out_reg = inIOC;
				4'hD: out_reg = inIOD;
				4'hE: out_reg = inIOE;
				4'hF: out_reg = inIOF;
				default: out_reg = 16'h0000; // shouldn't happen
			endcase
		end else begin
			// Return 0 for unmapped addresses
			out_reg = 16'h0000;
		end
	end

	assign out = out_reg;

endmodule
