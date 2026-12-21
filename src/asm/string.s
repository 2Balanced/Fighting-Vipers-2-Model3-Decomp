/* FUNC 0x1E18 0x1A8 */
# Copying memory and strings
#
# memcpy and the routines for strings do much the same as those of the C library. In between:
# waiting for a time, waiting for a button, and next_test_value, which gives the tests of the
# graphics board their answers since they no longer ask for them.

    .include "asm.inc"
    .include "model3.inc"

    .text

# Copies r5 bytes from r4 to r3. r5 must not be 0.
func    memcpy
    addi    r3, r3, -1
    addi    r4, r4, -1
.L_1E20:
    lbzu    r6, 1(r4)
    stbu    r6, 1(r3)
    addic.  r5, r5, -1
    bne-    .L_1E20
    blr

# Copies the string at r4 to r3.
func    str_copy
    addi    r3, r3, -1
    addi    r4, r4, -1
.L_1E3C:
    lbzu    r5, 1(r4)
    stbu    r5, 1(r3)
    cmpwi   r5, 0
    bne-    .L_1E3C
    blr

# Copies at most r5 + 1 characters (r5 below 1024) of the string at r4 to r3. It never ends the
# copy with a 0.
func    str_ncopy
    andi.   r5, r5, 0x3FF
    addi    r3, r3, -1
    addi    r4, r4, -1
.L_1E5C:
    lbzu    r0, 1(r4)
    cmpwi   r0, 0
    beq     .L_1E78
    stbu    r0, 1(r3)
    addi    r5, r5, -1
    cmpwi   r5, 0
    bge     .L_1E5C
.L_1E78:
    blr

# Like str_ncopy, but always ends the copy. Nothing calls it.
func    str_ncopy_end
    andi.   r5, r5, 0x3FF
    addi    r3, r3, -1
    addi    r4, r4, -1
.L_1E88:
    lbzu    r0, 1(r4)
    stbu    r0, 1(r3)
    cmpwi   r0, 0
    beq     .L_1EAC
    addi    r5, r5, -1
    cmpwi   r5, 0
    bge     .L_1E88
    li      r0, 0
    stb     r0, 0(r3)
.L_1EAC:
    blr

# Appends the string at r4 to the one at r3.
func    str_append
    addi    r3, r3, -1
.L_1EB4:
    lbzu    r5, 1(r3)
    cmpwi   r5, 0
    bne-    .L_1EB4
    addi    r3, r3, -1
    addi    r4, r4, -1
.L_1EC8:
    lbzu    r5, 1(r4)
    stbu    r5, 1(r3)
    cmpwi   r5, 0
    bne-    .L_1EC8
    blr

# Waits until r3:r4 ticks of the time base have passed.
func    wait_time
.L_1EDC:
    mftbu   r6
    mftb    r5
    mftbu   r10
    cmpw    r10, r6
    bne-    .L_1EDC
    addc.   r7, r5, r4
    adde    r8, r6, r3
.L_1EF8:
    mftbu   r6
    mftb    r5
    mftbu   r10
    cmpw    r10, r6
    bne-    .L_1EF8
    cmplw   r6, r8
    bne-    .L_1EF8
    cmplw   r5, r7
    blt-    .L_1EF8
    blr

# Waits for the service or the test button. Returns 1 for service, 0 for test.
func    wait_button
    enter
    bl      wait_vblank
.L_1F30:
    getw    r3, irq_buttons_pressed
    li32    r4, 0xC000000C
    and.    r4, r4, r3
    beq-    .L_1F30
    btst    r3, 3
    bne     .L_1F6C
    btst    r3, 30
    bne     .L_1F6C
    btst    r3, 2
    bne     .L_1F7C
    btst    r3, 31
    bne     .L_1F7C
    b       .L_1F30
.L_1F6C:
    li      r3, 1
    b       .L_1F80
    li      r3, 7
    b       .L_1F80
.L_1F7C:
    li      r3, 0
.L_1F80:
    return

# Returns the next word of list test_menu_answers; test_list_pos counts. It gets the title (r3)
# and the lines (r4) of a menu, but shows neither.
func    next_test_value
    getw    r3, test_list_pos
    slwi    r5, r3, 2
    addi    r3, r3, 1
    putw    r3, test_list_pos
    addr    r4, test_menu_answers
    lwzx    r3, r4, r5
    blr

# Does nothing.
func    string_empty
    blr
    .space  4
