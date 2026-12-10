.data

divisible_by_9 : .asciiz "The number is divisible by 9."
notdivisible_by_9 : .asciiz "The number is NOT divisible by 9."

.word
.text

main:
	li $v0 5
	syscall
	
	move $t0 $v0
	li $t1 0
	li $t9 10
	li $t3 0
	li $t8 9
	
division:
	beq $t0 $zero compare
	div $t0 $t0 $t9
	mfhi $t3
	add $t1 $t3 $t1
	j division 
	
divisibleby9:
	li $v0 4
	la $a0 divisible_by_9
	syscall
	
	j exit
compare:
	div $t1 $t1 $t8
	mfhi $t3
	beq $t3 $zero divisibleby9
	
	li $v0 4
	la $a0 notdivisible_by_9
	syscall
	
exit:
	li $v0 10
	syscall
	

	
	