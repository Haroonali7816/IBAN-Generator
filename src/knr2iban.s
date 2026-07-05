	.data
	.globl knr2iban
	.text
# -- knr2iban
# Arguments:
# a0: IBAN buffer (22 bytes)
# a1: BLZ buffer (8 bytes)
# a2: KNR buffer (10 bytes)
knr2iban:
	mv     a3 a0
	li     t0 68             # Store D
	sb     t0 0(a0)
	li     t1 69             # Store E
	sb     t1 1(a0)
	li     t2 48             # Storing 1
	sb     t2 2(a0)
	sb     t2 3(a0)

# now we load blz in bytes 4-11 & 12-22.
	addi   a0 a0 4           # start from the 5th byte
	li     t1 0              # counter for blz loop
	li     t2 8              # bytes we want for blz
	li     t3 0              # Counter for knr loop
	li     t4 10             # bytes we want for knr

blz_loop: # putting blz digits in a0
	bge    t1 t2 knr_loop
	lbu    t0 0(a1)
	sb     t0 0(a0)
	addi   a1 a1 1
	addi   t1 t1 1
	addi   a0 a0 1
	j      blz_loop

knr_loop: # putting knr digits in a0
	bge    t3 t4 end_loop
	lbu    t0 0(a2)
	sb     t0 0(a0)
	addi   a2 a2 1
	addi   t3 t3 1
	addi   a0 a0 1
	j      knr_loop

end_loop: # basically we call validate checksum to generate check digits.
	mv     a0 a3
	addi   sp sp -4
	sw     ra 0(sp)
	call   validate_checksum
	li     t5 1
	beq    a0 t5 end_knr
	mv     a4 a0             # Return value of validate check sum copied to a4.
	lw     ra 0(sp)
	addi   sp sp 4
	li     t6 98
	sub    t1 t6 a4          # This gives us value of check digit, stores it in t1.

# tenth digit
	li     t2 10
	rem    t3 t1 t2          # second check digit
	div    t4 t1 t2          # first check digit
	addi   t3 t3 48
	addi   t4 t4 48

	mv     a0 a3
	sb     t4 2(a0)          # we have stored t4 in 3rd byte of a0.
	sb     t3 3(a0)          # we have stored t3 in 4th byte of a0.

end_knr:
	jr     ra
