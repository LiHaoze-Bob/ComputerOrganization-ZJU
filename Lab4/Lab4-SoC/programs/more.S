.option norvc
.global _start
_start:
    lui   x1,0x80000
    addi  x2,x0,33
    sra   x3,x1,x2
    srl   x4,x1,x2
    sll   x5,x2,x2
    sltu  x6,x2,x1
    slt   x7,x2,x1
    srai  x8,x1,31
    slli  x9,x2,31
    sltiu x10,x2,-1
    sltiu x11,x1,1
    bne   x6,x10,failed
    bne   x4,x3,call_test
failed:
    addi  x12,x0,-1
    sw    x12,-32(x0)
    jal   x0,failed
call_test:
    jal   x13,subroutine
    addi  x14,x0,67
    sw    x14,256(x0)
    lw    x15,256(x0)
    lui   x17,0xe0000
    lui   x18,0xf0000
display:
    sw    x15,0(x17)
    sw    x15,0(x18)
    jal   x0,display
subroutine:
    jalr  x16,1(x13)
