	.data
	.globl modulo_str
	.text

# --- modulo_str ---
# Arguments:
# a0: start address of the buffer
# a1: number of bytes in the buffer
# a2: divisor
# Return:
# a0: the decimal number (encoded using ASCII digits '0' to '9') in the buffer [a0 to a0 + a1 - 1] modulo a2
modulo_str:
	li     t0 0             # counter to check branch condition.
	li     t1 0             # address tracker
	li     t2 0             # result is stored here temporarily
	li     t3 10            # As we multiply each digit by 10.

	# Main thing we use in this loop:
	# t2 is multiplied by 10, then we add the current digit extracted and finally mod this all by a2.

loop_horners:
	bge    t0 a1 end_horner
	add    t1 a0 t0         # move ahead in the buffer
	lb     t1 0(t1)         # load the digit in that byte in t1
	addi   t1 t1 -48        # convert ascii character to number
	mul    t2 t2 t3         # multiply result by 10
	add    t2 t2 t1         # then add current digit
	rem    t2 t2 a2         # mod that by a2 which is same as remainder when we divide t3 by a2.
	addi   t0 t0 1          # move counter ahead
	j      loop_horners

end_horner:
	mv     a0 t2
	jr     ra
