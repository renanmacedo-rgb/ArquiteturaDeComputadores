.data
.text
inicio:
	bne $s1, $s2, salto
	lw  $t1,  0($zero)
	lw  $t2,  4($zero)
	lw  $t0,  12($zero)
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
	sw $t2, 0($zero)
Funcao:
	addi $v1, $a0, 1
	jr $ra
