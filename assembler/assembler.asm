// Editing stage

// R12 stores drawing position
// R12 := -1
@R12
M=-1

// R13 is where it returns after drawing
// R13 := edit_loop
@edit_loop
D=A
@R13
M=D

(edit_loop)
@R12
M=M+1

//// if(KBD == 65) goto drawA;
@KBD
D=M
@65
D=D-A
@drawA
D;JEQ

//// if(KBD == 97) goto drawA;
@KBD
D=M
@97
D=D-A
@drawA
D;JEQ

//// if(KBD == 77) goto drawM;
@KBD
D=M
@77
D=D-A
@drawM
D;JEQ

//// if(KBD == 109) goto drawM;
@KBD
D=M
@109
D=D-A
@drawM
D;JEQ

//// if(KBD == 68) goto drawD;
@KBD
D=M
@68
D=D-A
@drawD
D;JEQ

//// if(KBD == 100) goto drawD;
@KBD
D=M
@100
D=D-A
@drawD
D;JEQ

//// if(KBD == 74) goto drawJ;
@KBD
D=M
@77
D=D-A
@drawM
D;JEQ

//// if(KBD == 106) goto drawJ;
@KBD
D=M
@109
D=D-A
@drawM
D;JEQ

//// if(KBD == 80) goto drawP;
@KBD
D=M
@80
D=D-A
@drawP
D;JEQ

//// if(KBD == 112) goto drawP;
@KBD
D=M
@112
D=D-A
@drawP
D;JEQ

//// if(KBD == 61) goto drawEquals;
@KBD
D=M
@61
D=D-A
@drawEquals
D;JEQ

//// if(KBD == 45) goto drawMinus;
@KBD
D=M
@45
D=D-A
@drawMinus
D;JEQ

//// if(KBD == 43) goto drawPlus;
@KBD
D=M
@43
D=D-A
@drawPlus
D;JEQ

// Otherwise keep waiting for a valid keycode
@R12
M=M-1
@edit_loop
0;JMP


#include "sprites.asm"
