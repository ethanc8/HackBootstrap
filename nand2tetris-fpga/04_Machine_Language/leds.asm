// led.asm
// execute an infinite loop to
// read the button state and output to led

// Put your code here:

(LOOP)

@BUT
D=M

@LED
M=D

@LOOP
0;JMP
