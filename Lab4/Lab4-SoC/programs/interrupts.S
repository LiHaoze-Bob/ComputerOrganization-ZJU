.option norvc
.global _start
_start:
    jal  x0,main
    jal  x0,bad_handler
    jal  x0,ecall_handler
    jal  x0,irq_handler
main:
    addi x1,x0,7
    sw   x1,256(x0)
    .word 0x020080b3     # Unsupported M-extension instruction; rd must not change.
    ecall
    lw   x2,256(x0)
    bne  x2,x1,failed
    addi x3,x0,1
    bne  x20,x3,failed
    bne  x21,x3,failed
    lui  x5,0xe0000
    lui  x6,0xf0000
loop:
    addi x7,x22,68
    sw   x7,0(x5)
    sw   x7,0(x6)
    jal  x0,loop
failed:
    addi x7,x0,-1
    sw   x7,-32(x0)
    jal  x0,failed
bad_handler:
    addi x20,x20,1
    sw   x20,260(x0)
    mret
ecall_handler:
    addi x21,x21,1
    sw   x21,264(x0)
    mret
irq_handler:
    addi x22,x22,1
    sw   x22,268(x0)
    mret
