// Editing stage

// Each row of pixels is 32 words wide
// So each row of characters is 512 words wide
// Stored as multiple of 512
// line := 0;
@line
M=0

// R13 is where it returns after drawing
// R13 := edit_loop;
@edit_loop
D=A
@R13
M=D

(linestart)
// char := -1;
@char
M=-1

(edit_loop)
// char := char + 1;
@char
M=M+1

// R12 := line + char;
@line
D=M
@char
D=D+M
@R12
M=D

// MARK - begin checks for characters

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

//// if(KBD == 59) goto drawSemicolon;
@KBD
D=M
@59
D=D-A
@drawSemicolon
D;JEQ

// MARK - Begin checks for letters

//// The following are Python-generated
// for i in range(65, 65 + 26): print(f"@KBD\nD=M\n@{i}\nD=D-A\n@draw{chr(i)}\nD;JEQ\n @KBD\nD=M\n@{i+32}\nD=D-A\n@draw{chr(i)}\nD;JEQ\n")

@KBD
D=M
@65
D=D-A
@drawA
D;JEQ

@KBD
D=M
@97
D=D-A
@drawA
D;JEQ

@KBD
D=M
@66
D=D-A
@drawB
D;JEQ

@KBD
D=M
@98
D=D-A
@drawB
D;JEQ

@KBD
D=M
@67
D=D-A
@drawC
D;JEQ

@KBD
D=M
@99
D=D-A
@drawC
D;JEQ

@KBD
D=M
@68
D=D-A
@drawD
D;JEQ

@KBD
D=M
@100
D=D-A
@drawD
D;JEQ

@KBD
D=M
@69
D=D-A
@drawE
D;JEQ

@KBD
D=M
@101
D=D-A
@drawE
D;JEQ

@KBD
D=M
@70
D=D-A
@drawF
D;JEQ

@KBD
D=M
@102
D=D-A
@drawF
D;JEQ

@KBD
D=M
@71
D=D-A
@drawG
D;JEQ

@KBD
D=M
@103
D=D-A
@drawG
D;JEQ

@KBD
D=M
@72
D=D-A
@drawH
D;JEQ

@KBD
D=M
@104
D=D-A
@drawH
D;JEQ

@KBD
D=M
@73
D=D-A
@drawI
D;JEQ

@KBD
D=M
@105
D=D-A
@drawI
D;JEQ

@KBD
D=M
@74
D=D-A
@drawJ
D;JEQ

@KBD
D=M
@106
D=D-A
@drawJ
D;JEQ

@KBD
D=M
@75
D=D-A
@drawK
D;JEQ

@KBD
D=M
@107
D=D-A
@drawK
D;JEQ

@KBD
D=M
@76
D=D-A
@drawL
D;JEQ

@KBD
D=M
@108
D=D-A
@drawL
D;JEQ

@KBD
D=M
@77
D=D-A
@drawM
D;JEQ

@KBD
D=M
@109
D=D-A
@drawM
D;JEQ

@KBD
D=M
@78
D=D-A
@drawN
D;JEQ

@KBD
D=M
@110
D=D-A
@drawN
D;JEQ

@KBD
D=M
@79
D=D-A
@drawO
D;JEQ

@KBD
D=M
@111
D=D-A
@drawO
D;JEQ

@KBD
D=M
@80
D=D-A
@drawP
D;JEQ

@KBD
D=M
@112
D=D-A
@drawP
D;JEQ

@KBD
D=M
@81
D=D-A
@drawQ
D;JEQ

@KBD
D=M
@113
D=D-A
@drawQ
D;JEQ

@KBD
D=M
@82
D=D-A
@drawR
D;JEQ

@KBD
D=M
@114
D=D-A
@drawR
D;JEQ

@KBD
D=M
@83
D=D-A
@drawS
D;JEQ

@KBD
D=M
@115
D=D-A
@drawS
D;JEQ

@KBD
D=M
@84
D=D-A
@drawT
D;JEQ

@KBD
D=M
@116
D=D-A
@drawT
D;JEQ

@KBD
D=M
@85
D=D-A
@drawU
D;JEQ

@KBD
D=M
@117
D=D-A
@drawU
D;JEQ

@KBD
D=M
@86
D=D-A
@drawV
D;JEQ

@KBD
D=M
@118
D=D-A
@drawV
D;JEQ

@KBD
D=M
@87
D=D-A
@drawW
D;JEQ

@KBD
D=M
@119
D=D-A
@drawW
D;JEQ

@KBD
D=M
@88
D=D-A
@drawX
D;JEQ

@KBD
D=M
@120
D=D-A
@drawX
D;JEQ

@KBD
D=M
@89
D=D-A
@drawY
D;JEQ

@KBD
D=M
@121
D=D-A
@drawY
D;JEQ

@KBD
D=M
@90
D=D-A
@drawZ
D;JEQ

@KBD
D=M
@122
D=D-A
@drawZ
D;JEQ

// MARK - End checks for characters

// Check if it's a CR (13) or LF (10), or the simulator's Enter (128)
@KBD
D=M
@13
D=D-A
@newline
D;JEQ

@KBD
D=M
@10
D=D-A
@newline
D;JEQ

@KBD
D=M
@128
D=D-A
@newline
D;JEQ

// Otherwise keep waiting for a valid keycode
@char
M=M-1
@edit_loop
0;JMP

(newline)
// line := line + 512;
@512
D=A
@line
M=D+M
// goto linestart;
@linestart
0;JMP


#include "sprites.asm"
