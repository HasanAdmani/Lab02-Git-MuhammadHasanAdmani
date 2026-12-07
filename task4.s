.text
.globl main
main:
    # initialize testing vals
    li x5, 2               # a = 2 Outer loop 
    li x6, 3               # b = 3 Inner loop 
    li x10, 0x300          

    #outer looop
    li x7, 0               # i = 0

outer_loop:
    bge x7, x5, end2 
    li x29, 0              

inner_loop:
    bge x29, x6, end1 
    
    
    add x30, x7, x29       
    
    # address for D[4*j]
    # Shift left by 4 to * 16.
    slli x31, x29, 4       
    add x28, x10, x31     
   #store val 
    sw x30, 0(x28)         
    
    # innerloop
    addi x29, x29, 1       
    j inner_loop           
end1:
    # 7. Increment Outer Loop
    addi x7, x7, 1         
    j outer_loop           

end2:
    j end2          