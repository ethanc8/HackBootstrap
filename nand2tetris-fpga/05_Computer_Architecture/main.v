`default_nettype none
module main( 
  input CLK,			// external clock 100 MHz	
	input SW1,
  input SW2,
  output LED1,
  output LED2,
);
  wire [1:0] LED;
  assign LED = {LED2, LED1};

  wire [1:0] BUT;
  assign BUT = {SW2, SW1};

  HACK hack(.CLK(CLK), .BUT(BUT), .LED(LED));
endmodule