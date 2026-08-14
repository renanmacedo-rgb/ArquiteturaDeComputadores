.data
	n1: .word 1
	n2: .word 2
	n3: .word 3
	n4: .word 4
.text	
inicio:
	bne $s1, $s2, salto
	la $s0, n1
	lw  $t1,  0($s0)
	lw  $t2,  4($s0)
	lw  $t0,  12($s0)
	j loop
salto:
	j inicio
loop:
	add  $t3,  $t1,  $t2
	and  $t4,  $t3,  $t1
	sub  $t0,  $t0,  $t2
	or   $t5,  $t4,  $t1
	slt  $t6,  $t4,  $t5
	addi $t6, $t6, 1
	beq  $t2,  $t0,  loop
exit:
	addi $a0, $zero, 10
	jal Funcao
	sw $t2, 0($s0)
	li $v0, 10
	syscall
Funcao:
addi $v1, $a0, 1
jr $ra
