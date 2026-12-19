.option norvc
.global _start
_start:
    addi x1,x0,5
    addi x2,x0,-8
    add  x3,x1,x2
    sub  x4,x1,x2
    and  x5,x1,x2
    or   x6,x1,x2
    xor  x7,x1,x2
    slt  x8,x2,x1
    srl  x9,x2,x1
    andi x10,x2,15
    ori  x11,x1,16
    xori x12,x1,-1
    slti x13,x2,-1
    srli x14,x2,31
    addi x0,x1,7
    sw   x4,256(x0)
    lw   x15,256(x0)
    beq  x15,x4,matched
    jal  x0,failed
matched:
    beq  x1,x2,failed
    jal  x16,fill
failed:
    addi x17,x0,-1
    sw   x17,-32(x0)
    jal  x0,failed
fill:
    addi x18,x0,272
    addi x19,x0,4
fill_loop:
    sw   x19,0(x18)
    lw   x20,0(x18)
    beq  x19,x20,next
    jal  x0,failed
next:
    addi x18,x18,4
    addi x19,x19,-1
    beq  x19,x0,passed
    jal  x0,fill_loop
passed:
    addi x17,x0,66
    addi x21,x0,-1
    srli x22,x21,4
    srli x21,x21,3
    xori x21,x21,-1     # E0000000 (seven-segment display)
    xori x22,x22,-1     # F0000000 (LEDs)
display:
    sw   x17,0(x21)
    sw   x17,0(x22)
    jal  x0,display
