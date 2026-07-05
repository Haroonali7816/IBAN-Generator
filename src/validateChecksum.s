	.data
new_buffer:
	.space  22
	.asciiz ""
	.globl  validate_checksum
	.text

# -- validate_checksum --
# Arguments:
# a0 : Address of a string containing a german IBAN (22 characters)
# Return:
# a0 : the checksum of the IBAN
validate_checksum:
	addi    a0 a0 4           # add 4 bytes to a0 so we start at 1st byte after check digits
	li      t1 18             # digits we want to extract in loop one.
	la      t2 new_buffer     # another buffer where we first load blz and knr and then check digits
	li      t3 0              # counter for loop one.
	li      t4 4              # we want total 4 extractions in loops 2 i.e D, E and 2 digits
	li      t5 0              # counter for loop two

loop_one: # This loop copies the last 18 digits of the IBAN to t2.
	bge     t3 t1 c_1
	lbu     t0 0(a0)
	sb      t0 0(t2)
	addi    t2 t2 1           # Add one byte to current address of buffer
	addi    t3 t3 1
	addi    a0 a0 1
	j       loop_one

c_1:
	addi    a0 a0 -22         # after loop one we move back to first byte of a0, that is where check digit starts.

loop_two: # This loop copies first 4 bytes of IBAN to end of t2
	bge     t5 t4 c_2
	lbu     t0 0(a0)
	sb      t0 0(t2)
	addi    t2 t2 1
	addi    t5 t5 1
	addi    a0 a0 1
	j       loop_two

c_2:
	la      t2 new_buffer     # we point back to start of t2.
	li      t1 0              # result register
	li      t3 0              # counter
	li      t4 22             # condition for loop_mod.
	li      t5 65             # condition for deciding if loaded byte is a digit or character.

loop_mod:
	bge     t3 t4 end
	add     t6 t2 t3          # we are iterating through t2 one by one.
	lbu     t0 0(t6)
	li      t5 65
	blt     t0 t5 digit_loop  # if byte < 65 then it is a digit otherwise character.

character_loop:
# since buffer has 22 bytes, and character has 2 digits, we move one by one.
	addi    t0 t0 -55
	li      t6 10
	div     t5 t0 t6          # this gives us the tenth's value for that digit(1 from 13 of D)
	mul     t1 t1 t6          # We apply horner's method to the extracted digit.
	add     t1 t1 t5
	li      t6 97
	rem     t1 t1 t6

	li      t6 10

# now we move to unit part of that( 3 fro 13 of D)
	rem     t5 t0 t6          # this gives us unit part
	mul     t1 t1 t6
	add     t1 t1 t5
	li      t6 97
	rem     t1 t1 t6
	j       loop_mod_end

digit_loop:
	addi    t0 t0 -48         # convert from ascii to digit.
	li      t6 10
	mul     t1 t1 t6          # horner's method is (t1 * 10 + current_digit) mod 97
	add     t1 t1 t0
	li      t6 97
	rem     t1 t1 t6

loop_mod_end:
	addi    t3 t3 1
	j       loop_mod

end:
	mv      a0 t1
	jr      ra
