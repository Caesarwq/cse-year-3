.data
array:      .word 1, 5, 3, 7, 2, 4, 8  # Example array
array_size: .word 7                    # Number of elements in the array
count_msg:  .asciiz "Count of elements greater than 3: "

.text
.globl main

main:
	la $t0 array
	lw $t1 array_size
	li $t2 0
	li $t3 3
	
	
loop:

	beq $t1 $zero exit
	lw $t4 0($t0)
	bgt $t4 $t3 inc_elements
	
	
dec_arr_size:
	
	subi $t1 $t1 1
	addi $t0 $t0 4
	j loop
	
	
inc_elements:

	addi $t2 $t2 1
	j dec_arr_size
	

exit:
	li $v0 4
	la $a0 count_msg
	syscall
	
	li $v0 1
	la $a0 ($t2)
	syscall
	
	
	li $v0 10             
   	syscall
	
	
