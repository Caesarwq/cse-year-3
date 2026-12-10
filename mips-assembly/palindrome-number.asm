main:
	li $v0 5
	syscall
	
	move $t0 $v0
	move $t1 $t0
	li $t2 0
	li $t7 10
	
reverse:
	beq $t1 $zero compare
	div $t1 $t1 10
	mfhi $t3
	mult $t2 $t7
	mflo $t2
	add $t2 $t2 $t3
	j reverse
	
	
compare:
	beq $t0 $t2 palindrom
	li $v0 1
	li $a0 0
	syscall
	j end
	
palindrom:
	li $v0 1
	li $a0 1
	syscall
	
end:
	li $v0 10
	syscall
