# HackBootstrap

Bootstrap to JACK from pure source code and an FPGA (we use the NandLand Go Board). 

## Current progress

### Hardware

* [X] Implement Hack in Verilog, following https://gitlab.com/x653/nand2tetris-fpga/
* [X] Port the Hack implementation to NandLand Go Board, and boot it on the NandLand Go Board
* [ ] Replace the ROM with executable RAM, so that the assembled code in the future step can be executed
* [ ] Clean up the Hack code
* [ ] Implement appropriate I/O devices
  * [ ] UART
  * [ ] VGA
  * [ ] More input, probably similar to https://digilent.com/reference/_media/reference/pmod/pmodbtn/pmodbtn_sch.pdf

### Software

* [ ] A basic "hex0" ASCII hex-to-binary converter supporting comments  
  * This should be as minimal as possible, since it will be a binary that the user must trust to correspond to source code  
  * This is inspired by the hex0 from [stage0-posix](https://github.com/oriansj/stage0-posix)  
* [ ] A "hex1" assembler that still only has hex instructions, but now has one-character labels  
  * This would be written in hex0 code  
* [ ] A "hex2" assembler which has full A-instruction support  
  * This would be written in hex1 code  
* [ ] A final basic assembler that fully supports Hack assembly, which could be used in future projects to bootstrap to the Jack compiler or a C compiler  
  * This would be written in hex2 code

## Try it

Enter the virtual environment:
```bash
pixi shell -e apio0
```

This rquires the pixi package manager (<https://pixi.sh/>).

First, you should compile one of the test programs, `leds` or `mult`. See the project 4 and 5 readmes for details on these.

```bash
cd nand2tetris-fpga/04_Machine_Language
make leds # or mult
```

Now, you can build and upload the Hack computer to your board.

```bash
cd nand2tetris-fpga/05_Computer_Architecture/04_HACK
apio clean
apio build
sudo -E env PATH="$PATH" apio upload
```

