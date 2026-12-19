# No hand-inserted NOPs. A wrong redirect will change RAM or a register.
main:
    addi x0,x0,7
    addi x1,x0,5
    addi x2,x0,1       # immediate low bits match rd but rs2 is unused
    add  x3,x1,x2
    sw   x3,12(x0)
    lw   x4,12(x0)
    beq  x4,x0,wrong   # RAW and branch, fall through
    sub  x5,x4,x2
    bne  x5,x1,wrong   # RAW and branch, fall through
    addi x6,x0,2
again:
    addi x6,x6,-1
    bne  x6,x0,again   # taken then not taken
    jal  x7,target
wrong:
    sw   x1,16(x0)
    addi x8,x0,42
    addi x9,x0,42
target:
    addi x10,x7,4
    addi x11,x0,16
    sw   x10,-4(x11)
    lw   x12,-4(x11)
    xor  x13,x12,x10
    beq  x13,x0,done
    sw   x2,20(x0)
done:
    slli x14,x2,31
    srli x15,x14,31
    slt  x16,x14,x1
    jal  x0,main
