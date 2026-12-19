# The first three versions have no interlocks. Leave three slots after writes.
main:
    lw   x1,8(x0)
    addi x2,x0,1
    addi x3,x0,-1
    nop
    nop
    nop
    slt  x4,x1,x2
    slt  x5,x2,x1
    slt  x6,x1,x3
    slt  x7,x3,x1
    slt  x8,x3,x3
    beq  x2,x2,yes
    nop
    nop
    nop
    sw   x2,16(x0)
yes:
    bne  x2,x3,end
    nop
    nop
    nop
    sw   x2,20(x0)
end:
    jal  x9,main
    nop
    nop
    nop
