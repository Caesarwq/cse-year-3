    .data
array:  .word 1, 2, 3, 4, 5, 6, 7, 8, 9, 10    # Array of integers
size:   .word 10                               # Size of the array

    .text
    .globl main
main:
	
	la $t0 array
	lw $t1 size
	li $t2 0
	
loop:
	beq $t1 0 exit
	lw $t3 0($t0)
	add $t2 $t3 $t2
	
	addi $t0 $t0 4
	subi $t1 $t1 1
	j loop
			
exit:
	li $v0 1
	add $a0 $t2 $zero
	syscall
	
	li $v0 10
	syscall
