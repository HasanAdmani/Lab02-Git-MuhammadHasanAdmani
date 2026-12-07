.text
    .globl main
main:
    #setup for variables based on manual 
    li x24, 0x200       
    li x25, 10          
    li x22, 0          
    
# first loop from listing 6 a[i] = i
loop1:
    bge x22, x25, end1  
    slli x26, x22, 2   
    add x27, x24, x26   
    sw x22, 0(x27)      
    addi x22, x22, 1    
    j loop1            
end1:
#reseting vari for 2nd loop
   
    li x22, 0         
    li x23, 0           #sum
    
# loop 2 sum= sum + a[i]
loop2:
    bge x22, x25, end
    slli x26, x22, 2    
    add x27, x24, x26   
    lw x28, 0(x27)      
    add x23, x23, x28   
    addi x22, x22, 1    
    j loop2             
end:
    j end          