`default_nettype none
module top(
	input SW1,
	input SW2,
	output LED1,
	output LED2
);

	HalfAdder HA(.a(SW1),.b(SW2),.sum(LED1),.carry(LED2));
	
endmodule
