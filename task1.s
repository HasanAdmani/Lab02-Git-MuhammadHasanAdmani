.text
.globl main
main:
    #assigning values
    li x20, 8    #g
    li x21, 7    #h
    li x22, 4    #i
    li x23, 5    #j

    #listing code
    bne x22,x23, Else
    add x19, x20, x21
    beq x0, x0, Exit 


    Else: sub x19, x20, x21

    Exit: 

Send: j end