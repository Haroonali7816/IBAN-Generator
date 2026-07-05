	.data
	.globl iban2knr
	.text
# -- iban2knr
# Arguments:
# a0: IBAN buffer (22 bytes)
# a1: BLZ buffer (8 bytes)
# a2: KNR buffer (10 bytes)
iban2knr:

# Add 4 bytes to address of s1 so that we start from 5th byte which is where BLZ starts.
	addi   a0 a0 4
	li     t2 0
	li     t3 0
	li     t4 8
	li     t5 10

# This loop works on extracting all the digits from the BLZ part.
loop_blz:
# A comparison is made to make sure we are still in BLZ part.
	bge    t2 t4 loop_knr
# We first load the address of the current byte in t0.
	lbu    t0 0(a0)
# Once condition is fulfiled , we store the digit into the buffer for BLZ.
	sb     t0 0(a1)
	addi   a1 a1 1            # We move ahead in the output buffer.
	addi   t2 t2 1            # Adding one byte in the current address.
	addi   a0 a0 1
	j      loop_blz

# This is the loop that will work on extracting the KNR part.
loop_knr:
	bge    t3 t5 iban2knr_end # This condition makes sure we are still in KNR part.
	lbu    t1 0(a0)           # Similarly, first we load the address.
	sb     t1 0(a2)
	addi   a2 a2 1
	addi   t3 t3 1
	addi   a0 a0 1
	j      loop_knr
iban2knr_end:
	jr     ra